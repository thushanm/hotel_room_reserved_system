package com.oceanview.hotel.strategy;

import java.math.BigDecimal;

public class StandardPricingStrategy implements PricingStrategy {
    @Override
    public BigDecimal getRatePerNight() {
        return new BigDecimal("15000");
    }

    @Override
    public BigDecimal calculateTotal(int nights) {
        BigDecimal subtotal = getRatePerNight().multiply(new BigDecimal(nights));
        if (nights >= 5) {
            return subtotal.multiply(new BigDecimal("0.95")); // 5% discount
        }
        return subtotal;
    }
}
