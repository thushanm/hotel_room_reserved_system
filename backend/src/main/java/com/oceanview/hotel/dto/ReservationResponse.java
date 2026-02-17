package com.oceanview.hotel.dto;

import com.oceanview.hotel.entity.RoomType;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class ReservationResponse {
    private String reservationNo;
    private String guestName;
    private String address;
    private String contactNo;
    private String roomNumber;
    private RoomType roomType;
    private LocalDateTime checkInDate;
    private LocalDateTime checkOutDate;
    private Integer totalNights;
    private BigDecimal totalAmount;
}
