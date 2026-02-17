package com.oceanview.hotel.controller;

import com.oceanview.hotel.service.ReservationService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequiredArgsConstructor
@lombok.extern.slf4j.Slf4j
public class ViewController {

    private final ReservationService reservationService;

    @GetMapping("/login-page")
    public String login() {
        return "login";
    }

    @GetMapping("/")
    public String dashboard() {
        return "dashboard";
    }

    @GetMapping("/reservations/new")
    public String newReservation() {
        return "reservation-form";
    }

    @GetMapping("/reservations/search")
    public String searchReservation() {
        return "search-reservation";
    }

    @GetMapping("/billing")
    public String billing(@RequestParam(required = false) String no, Model model) {
        if (no != null && !no.isEmpty()) {
            try {
                model.addAttribute("bill", reservationService.calculateBill(no));
            } catch (Exception e) {
                model.addAttribute("error", "Reservation not found");
            }
        }
        return "billing";
    }

    @GetMapping("/help")
    public String help(Model model) {
        model.addAttribute("guidelines", "1. Login with credentials.\n2. Navigate to 'New Reservation' to add a guest.\n3. Search by reservation number to view details or generate bill.\n4. Reservations for 5 or more nights get a 5% discount.");
        return "help";
    }
}
