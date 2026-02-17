<%@ include file="header.jsp" %>

    <div
        class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
        <h1 class="h2">System Help & Guidelines</h1>
    </div>

    <div class="card p-5 mx-auto" style="max-width: 800px;">
        <div class="d-flex align-items-center mb-4">
            <i class="bi bi-info-circle text-primary me-3" style="font-size: 2.5rem;"></i>
            <h3 class="m-0">How to use the System</h3>
        </div>

        <ul class="list-group list-group-flush mb-4">
            <li class="list-group-item d-flex align-items-start">
                <i class="bi bi-check2-circle text-success me-3 mt-1"></i>
                <div>
                    <strong>Authentication:</strong>
                    <p class="text-muted m-0">Only authorized ADMIN and STAFF can access the management portal.</p>
                </div>
            </li>
            <li class="list-group-item d-flex align-items-start">
                <i class="bi bi-check2-circle text-success me-3 mt-1"></i>
                <div>
                    <strong>Bookings:</strong>
                    <p class="text-muted m-0">Use the 'New Reservation' form for new guests. Ensure unique reservation
                        numbers.</p>
                </div>
            </li>
            <li class="list-group-item d-flex align-items-start">
                <i class="bi bi-check2-circle text-success me-3 mt-1"></i>
                <div>
                    <strong>Pricing Rules:</strong>
                    <p class="m-0 text-muted">Rates are calculated per night: Standard (15K), Deluxe (25K), Suite (40K).
                    </p>
                    <span class="badge bg-info text-dark mt-2">Nights >= 5 gets 5% Discount!</span>
                </div>
            </li>
            <li class="list-group-item d-flex align-items-start">
                <i class="bi bi-check2-circle text-success me-3 mt-1"></i>
                <div>
                    <strong>Invoicing:</strong>
                    <p class="text-muted m-0">Search for a booking and click 'Generate Bill' to see the printable
                        breakdown.</p>
                </div>
            </li>
        </ul>

        <div class="alert alert-light border text-center">
            Contact IT Support at <strong>support@oceanview.lk</strong> for any technical issues.
        </div>
    </div>

    <%@ include file="footer.jsp" %>