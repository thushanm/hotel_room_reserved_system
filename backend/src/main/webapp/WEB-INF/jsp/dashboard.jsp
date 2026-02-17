<%@ include file="header.jsp" %>

    <div
        class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
        <h1 class="h2">Dashboard</h1>
    </div>

    <div class="row row-cols-1 row-cols-md-3 g-4">
        <div class="col">
            <div class="card h-100 p-3 text-center" onclick="location.href='/reservations/new'"
                style="cursor: pointer;">
                <div class="card-body">
                    <i class="bi bi-plus-circle-fill text-success" style="font-size: 3rem;"></i>
                    <h5 class="card-title mt-3">New Reservation</h5>
                    <p class="card-text text-muted">Add a new guest booking to the system.</p>
                </div>
            </div>
        </div>
        <div class="col">
            <div class="card h-100 p-3 text-center" onclick="location.href='/reservations/search'"
                style="cursor: pointer;">
                <div class="card-body">
                    <i class="bi bi-search text-primary" style="font-size: 3rem;"></i>
                    <h5 class="card-title mt-3">Search Booking</h5>
                    <p class="card-text text-muted">Find existing reservations by ID.</p>
                </div>
            </div>
        </div>
        <div class="col">
            <div class="card h-100 p-3 text-center" onclick="location.href='/billing'" style="cursor: pointer;">
                <div class="card-body">
                    <i class="bi bi-receipt-cutoff text-warning" style="font-size: 3rem;"></i>
                    <h5 class="card-title mt-3">Billing</h5>
                    <p class="card-text text-muted">Calculate totals and print guest bills.</p>
                </div>
            </div>
        </div>
    </div>

    <div class="mt-5 p-4 bg-light rounded shadow-sm">
        <h4>Ocean View Resort - System Overview</h4>
        <p>Welcome to the management portal. Efficiently handle room reservations, guest details, and automated billing
            operations for the Galle property.</p>
    </div>

    <%@ include file="footer.jsp" %>