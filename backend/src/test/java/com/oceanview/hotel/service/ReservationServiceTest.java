package com.oceanview.hotel.service;

import com.oceanview.hotel.entity.RoomType;
import com.oceanview.hotel.repository.ReservationRepository;
import com.oceanview.hotel.strategy.PricingStrategy;
import com.oceanview.hotel.strategy.PricingStrategyFactory;
import com.oceanview.hotel.strategy.StandardPricingStrategy;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;
import org.modelmapper.ModelMapper;

import java.math.BigDecimal;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.when;

class ReservationServiceTest {

    @Mock
    private ReservationRepository reservationRepository;

    @Mock
    private PricingStrategyFactory pricingStrategyFactory;

    @Mock
    private ModelMapper modelMapper;

    @InjectMocks
    private ReservationService reservationService;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    void testStandardPricingCalculation() {
        PricingStrategy standardStrategy = new StandardPricingStrategy();
        
        // 4 nights - no discount
        BigDecimal total4 = standardStrategy.calculateTotal(4);
        assertEquals(new BigDecimal("60000"), total4);

        // 5 nights - 5% discount (15000 * 5 = 75000; 75000 * 0.95 = 71250)
        BigDecimal total5 = standardStrategy.calculateTotal(5);
        assertEquals(new BigDecimal("71250.00"), total5);
    }
}
