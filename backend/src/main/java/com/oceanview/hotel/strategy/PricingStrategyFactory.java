package com.oceanview.hotel.strategy;

import com.oceanview.hotel.entity.RoomType;
import org.springframework.stereotype.Component;

@Component
public class PricingStrategyFactory {
    public PricingStrategy getStrategy(RoomType roomType) {
        return switch (roomType) {
            case STANDARD -> new StandardPricingStrategy();
            case DELUXE -> new DeluxePricingStrategy();
            case SUITE -> new SuitePricingStrategy();
        };
    }
}
