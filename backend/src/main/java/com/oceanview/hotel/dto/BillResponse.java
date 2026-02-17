package com.oceanview.hotel.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class BillResponse {
    private String reservationNo;
    private String guestName;
    private String checkInDate;
    private String checkOutDate;
    private int nights;
    private BigDecimal ratePerNight;
    private BigDecimal subtotal;
    private BigDecimal discount;
    private BigDecimal total;
}
