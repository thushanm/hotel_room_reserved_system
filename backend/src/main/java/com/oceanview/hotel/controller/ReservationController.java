package com.oceanview.hotel.controller;

import com.oceanview.hotel.dto.BillResponse;
import com.oceanview.hotel.dto.ReservationRequest;
import com.oceanview.hotel.dto.ReservationResponse;
import com.oceanview.hotel.service.ReservationService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;

@RestController
@RequestMapping("/api")
@RequiredArgsConstructor
public class ReservationController {
    private final ReservationService reservationService;

    @PostMapping("/reservations")
    public ResponseEntity<ReservationResponse> createReservation(@Valid @RequestBody ReservationRequest request) {
        return ResponseEntity.ok(reservationService.createReservation(request));
    }

    @GetMapping("/reservations/{reservationNo}")
    public ResponseEntity<ReservationResponse> getReservation(@PathVariable String reservationNo) {
        return ResponseEntity.ok(reservationService.getReservation(reservationNo));
    }

    @GetMapping("/reservations")
    public ResponseEntity<List<ReservationResponse>> getReservations(
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime from,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime to
    ) {
        if (from == null || to == null) {
             return ResponseEntity.ok(reservationService.getReservationsByDate(LocalDateTime.now().minusYears(1), LocalDateTime.now().plusYears(1)));
        }
        return ResponseEntity.ok(reservationService.getReservationsByDate(from, to));
    }

    @GetMapping("/reservations/booked")
    public ResponseEntity<List<String>> getBookedRooms(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime checkIn,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime checkOut,
            @RequestParam com.oceanview.hotel.entity.RoomType type
    ) {
        return ResponseEntity.ok(reservationService.getBookedRoomNumbers(checkIn, checkOut, type));
    }

    @GetMapping("/billing/{reservationNo}")
    public ResponseEntity<BillResponse> getBill(@PathVariable String reservationNo) {
        return ResponseEntity.ok(reservationService.calculateBill(reservationNo));
    }

    @DeleteMapping("/reservations/{reservationNo}")
    public ResponseEntity<Void> cancelReservation(@PathVariable String reservationNo) {
        reservationService.cancelReservation(reservationNo);
        return ResponseEntity.noContent().build();
    }
    
    @PutMapping("/reservations/{reservationNo}")
    public ResponseEntity<ReservationResponse> updateReservation(@PathVariable String reservationNo, @Valid @RequestBody ReservationRequest request) {
        return ResponseEntity.ok(reservationService.updateReservation(reservationNo, request));
    }

    @GetMapping("/help")
    public ResponseEntity<String> getHelp() {
        return ResponseEntity.ok("Usage Guidelines: \n1. Login with credentials.\n2. Navigate to 'New Reservation' to add a guest.\n3. Search by reservation number to view details or generate bill.\n4. Reservations for 5 or more nights get a 5% discount.");
    }
}
