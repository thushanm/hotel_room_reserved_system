package com.oceanview.hotel.service;

import com.oceanview.hotel.dto.BillResponse;
import com.oceanview.hotel.dto.ReservationRequest;
import com.oceanview.hotel.dto.ReservationResponse;
import com.oceanview.hotel.entity.Reservation;
import com.oceanview.hotel.exception.ResourceNotFoundException;
import com.oceanview.hotel.repository.ReservationRepository;
import com.oceanview.hotel.strategy.PricingStrategy;
import com.oceanview.hotel.strategy.PricingStrategyFactory;
import lombok.RequiredArgsConstructor;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ReservationService {
    private final ReservationRepository reservationRepository;
    private final PricingStrategyFactory pricingStrategyFactory;
    private final ModelMapper modelMapper;

    @Transactional
    public ReservationResponse createReservation(ReservationRequest request) {
        // 1. Check if specific room is already booked
        List<String> bookedRooms = reservationRepository.findBookedRoomNumbers(
                request.getRoomType(), request.getCheckInDate(), request.getCheckOutDate());
        
        if (bookedRooms.contains(request.getRoomNumber())) {
            throw new RuntimeException("Room " + request.getRoomNumber() + " is already booked for these dates.");
        }

        // 2. Auto-generate Reservation No
        String reservationNo = generateReservationNo();
        
        if (request.getCheckOutDate().isBefore(request.getCheckInDate())) {
            throw new RuntimeException("Check-out date must be after check-in date");
        }

        // Calculate nights based on days between, ensuring at least 1 night
        long nights = ChronoUnit.DAYS.between(request.getCheckInDate().toLocalDate(), request.getCheckOutDate().toLocalDate());
        if (nights == 0) nights = 1;

        PricingStrategy strategy = pricingStrategyFactory.getStrategy(request.getRoomType());
        BigDecimal totalAmount = strategy.calculateTotal((int) nights);

        Reservation reservation = Reservation.builder()
                .reservationNo(reservationNo)
                .guestName(request.getGuestName())
                .address(request.getAddress())
                .contactNo(request.getContactNo())
                .roomNumber(request.getRoomNumber()) 
                .roomType(request.getRoomType())
                .checkInDate(request.getCheckInDate())
                .checkOutDate(request.getCheckOutDate())
                .totalNights((int) nights)
                .totalAmount(totalAmount)
                .build();

        Reservation saved = reservationRepository.save(reservation);
        return modelMapper.map(saved, ReservationResponse.class);
    }

    private String generateReservationNo() {
        String datePart = java.time.format.DateTimeFormatter.ofPattern("yyMMdd").format(LocalDate.now());
        String randomPart = String.format("%04d", new java.util.Random().nextInt(10000));
        return "RES-" + datePart + "-" + randomPart;
    }

    public List<String> getBookedRoomNumbers(LocalDateTime from, LocalDateTime to, com.oceanview.hotel.entity.RoomType type) {
        return reservationRepository.findBookedRoomNumbers(type, from, to);
    }

    public ReservationResponse getReservation(String reservationNo) {
        Reservation reservation = reservationRepository.findByReservationNo(reservationNo)
                .orElseThrow(() -> new ResourceNotFoundException("Reservation not found"));
        return modelMapper.map(reservation, ReservationResponse.class);
    }

    public List<ReservationResponse> getReservationsByDate(LocalDateTime from, LocalDateTime to) {
        return reservationRepository.findByCheckInDateBetween(from, to)
                .stream()
                .map(r -> modelMapper.map(r, ReservationResponse.class))
                .collect(Collectors.toList());
    }

    public BillResponse calculateBill(String reservationNo) {
        Reservation reservation = reservationRepository.findByReservationNo(reservationNo)
                .orElseThrow(() -> new ResourceNotFoundException("Reservation not found"));

        PricingStrategy strategy = pricingStrategyFactory.getStrategy(reservation.getRoomType());
        BigDecimal rate = strategy.getRatePerNight();
        BigDecimal subtotal = rate.multiply(new BigDecimal(reservation.getTotalNights()));
        BigDecimal total = reservation.getTotalAmount();
        BigDecimal discount = subtotal.subtract(total);

        return BillResponse.builder()
                .reservationNo(reservation.getReservationNo())
                .guestName(reservation.getGuestName())
                .checkInDate(reservation.getCheckInDate().toString())
                .checkOutDate(reservation.getCheckOutDate().toString())
                .nights(reservation.getTotalNights())
                .ratePerNight(rate)
                .subtotal(subtotal)
                .discount(discount)
                .total(total)
                .build();
    }

    @Transactional
    public void cancelReservation(String reservationNo) {
        Reservation reservation = reservationRepository.findByReservationNo(reservationNo)
                .orElseThrow(() -> new ResourceNotFoundException("Reservation not found"));
        reservationRepository.delete(reservation);
    }

    @Transactional
    public ReservationResponse updateReservation(String reservationNo, ReservationRequest request) {
        Reservation reservation = reservationRepository.findByReservationNo(reservationNo)
                .orElseThrow(() -> new ResourceNotFoundException("Reservation not found"));

        if (!reservation.getRoomType().equals(request.getRoomType()) ||
            !reservation.getCheckInDate().equals(request.getCheckInDate()) ||
            !reservation.getCheckOutDate().equals(request.getCheckOutDate()) ||
            !reservation.getRoomNumber().equals(request.getRoomNumber())) {
            
            // Re-check availability
             List<String> bookedRooms = reservationRepository.findBookedRoomNumbers(
                    request.getRoomType(), request.getCheckInDate(), request.getCheckOutDate());
            
            if (bookedRooms.contains(request.getRoomNumber()) && 
                (!reservation.getRoomNumber().equals(request.getRoomNumber()))) {
                 throw new RuntimeException("Room " + request.getRoomNumber() + " is already booked.");
            }
        }

        long nights = ChronoUnit.DAYS.between(request.getCheckInDate().toLocalDate(), request.getCheckOutDate().toLocalDate());
        if (nights == 0) nights = 1;

        PricingStrategy strategy = pricingStrategyFactory.getStrategy(request.getRoomType());
        BigDecimal totalAmount = strategy.calculateTotal((int) nights);

        reservation.setGuestName(request.getGuestName());
        reservation.setAddress(request.getAddress());
        reservation.setContactNo(request.getContactNo());
        reservation.setRoomType(request.getRoomType());
        reservation.setRoomNumber(request.getRoomNumber());
        reservation.setCheckInDate(request.getCheckInDate());
        reservation.setCheckOutDate(request.getCheckOutDate());
        reservation.setTotalNights((int) nights);
        reservation.setTotalAmount(totalAmount);

        Reservation updated = reservationRepository.save(reservation);
        return modelMapper.map(updated, ReservationResponse.class);
    }
}
