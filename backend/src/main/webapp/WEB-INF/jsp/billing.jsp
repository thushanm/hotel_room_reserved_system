<%@ include file="header.jsp" %>

    <div
        class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom no-print">
        <h1 class="h2">Billing & Invoicing</h1>
        <c:if test="${not empty bill}">
            <button class="btn btn-secondary" onclick="window.print()"><i class="bi bi-printer"></i> Print Bill</button>
        </c:if>
    </div>

    <div class="card p-4 mb-4 no-print">
        <form action="/billing" method="get">
            <div class="row g-3 align-items-end">
                <div class="col-md-9">
                    <label for="no" class="form-label">Reservation Number</label>
                    <input type="text" class="form-control" name="no" value="${param.no}" required>
                </div>
                <div class="col-md-3">
                    <button type="submit" class="btn btn-outline-primary w-100 py-2">Get Bill</button>
                </div>
            </div>
        </form>

        <hr class="mt-4 mb-4">

        <h5 class="mb-3">Recent Reservations</h5>
        <div class="table-responsive" style="max-height: 300px; overflow-y: auto;">
            <table class="table table-sm table-hover">
                <thead class="table-light">
                    <tr>
                        <th>Res No</th>
                        <th>Guest</th>
                        <th>Amount</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="billingTableBody">
                    <tr>
                        <td colspan="4" class="text-center">Loading...</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', async () => {
            const tbody = document.getElementById('billingTableBody');
            try {
                const response = await fetch('/api/reservations');
                if (response.ok) {
                    const data = await response.json();
                    if (data.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="4" class="text-center">No records found</td></tr>';
                        return;
                    }
                    tbody.innerHTML = data.map(r =>
                        '<tr>' +
                        '<td>' + r.reservationNo + '</td>' +
                        '<td>' + r.guestName + '</td>' +
                        '<td>' + r.totalAmount.toLocaleString() + '</td>' +
                        '<td><a href="/billing?no=' + r.reservationNo + '" class="btn btn-sm btn-link">View Bill</a></td>' +
                        '</tr>'
                    ).join('');
                }
            } catch (e) {
                tbody.innerHTML = '<tr><td colspan="4" class="text-danger text-center">Error loading data</td></tr>';
            }
        });
    </script>

    <c:if test="${not empty error}">
        <div class="alert alert-danger no-print">${error}</div>
    </c:if>

    <c:if test="${not empty bill}">
        <div id="billPaper" class="card shadow-lg p-5 mx-auto" style="max-width: 800px; border: 1px solid #ddd;">
            <div class="text-center mb-5">
                <h1 class="display-5 fw-bold" style="color: #00695c;">OCEAN VIEW RESORT</h1>
                <p class="m-0">Beach Road, Galle, Sri Lanka</p>
                <p class="text-muted m-0">Tel: +94 91 123 4567 | info@oceanview.lk</p>
            </div>

            <hr>

            <div class="row mb-5">
                <div class="col-6">
                    <h5 class="text-muted">Invoice To:</h5>
                    <h3>${bill.guestName}</h3>
                    <p>Reservation: <strong>${bill.reservationNo}</strong></p>
                </div>
                <div class="col-6 text-end">
                    <h5 class="text-muted">Details:</h5>
                    <p>Date: <%= new java.util.Date() %>
                    </p>
                </div>
            </div>

            <table class="table table-striped mb-5">
                <thead class="table-dark">
                    <tr>
                        <th>Description</th>
                        <th class="text-center">Nights</th>
                        <th class="text-end">Rate</th>
                        <th class="text-end">Amount</th>
                    </tr>
                </thead>
                <tbody id="billBody">
                    <tr>
                        <td>
                            Room Accommodation<br>
                            <small class="text-muted">
                                Check-in: ${bill.checkInDate != null ? bill.checkInDate.replace('T', ' ') : ''} <br>
                                Check-out: ${bill.checkOutDate != null ? bill.checkOutDate.replace('T', ' ') : ''}
                            </small>
                        </td>
                        <td class="text-center">${bill.nights}</td>
                        <td class="text-end">${bill.ratePerNight}</td>
                        <td class="text-end">${bill.subtotal}</td>
                    </tr>
                </tbody>
            </table>

            <div class="row justify-content-end">
                <div class="col-5">
                    <div class="d-flex justify-content-between mb-2">
                        <span>Subtotal:</span>
                        <span>${bill.subtotal} LKR</span>
                    </div>
                    <div class="d-flex justify-content-between mb-2 text-danger">
                        <span>Discount (5%):</span>
                        <span>-${bill.discount} LKR</span>
                    </div>
                    <hr>
                    <div class="d-flex justify-content-between">
                        <h4 class="fw-bold">Total:</h4>
                        <h4 class="fw-bold">${bill.total} LKR</h4>
                    </div>
                </div>
            </div>

            <div class="mt-5 text-center text-muted">
                <p class="fst-italic">Thank you for staying with us at Ocean View Resort, Galle!</p>
            </div>
        </div>
    </c:if>

    <%@ include file="footer.jsp" %>