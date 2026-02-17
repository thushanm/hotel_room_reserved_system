package com.oceanview.hotel.strategy;

import java.math.BigDecimal;

public interface PricingStrategy {
    BigDecimal getRatePerNight();
    BigDecimal calculateTotal(int nights);
}
