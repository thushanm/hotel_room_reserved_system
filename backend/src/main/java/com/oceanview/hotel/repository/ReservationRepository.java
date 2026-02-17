package com.oceanview.hotel.repository;

import com.oceanview.hotel.entity.Reservation;
import com.oceanview.hotel.entity.RoomType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

public interface ReservationRepository extends JpaRepository<Reservation, Long> {
    Optional<Reservation> findByReservationNo(String reservationNo);
    List<Reservation> findByCheckInDateBetween(LocalDateTime startDate, LocalDateTime endDate);
    boolean existsByReservationNo(String reservationNo);
    @Query("SELECT r.roomNumber FROM Reservation r WHERE r.roomType = :roomType AND " +
           "(r.checkInDate < :checkOutDate AND r.checkOutDate > :checkInDate)")
    List<String> findBookedRoomNumbers(@Param("roomType") RoomType roomType,
                                       @Param("checkInDate") LocalDateTime checkInDate,
                                       @Param("checkOutDate") LocalDateTime checkOutDate);
}
