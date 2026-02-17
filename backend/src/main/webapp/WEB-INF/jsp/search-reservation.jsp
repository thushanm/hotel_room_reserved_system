<%@ include file="header.jsp" %>

    <div
        class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
        <h1 class="h2">Search Booking</h1>
    </div>

    <div class="card p-4 mb-4">
        <div class="row g-3 align-items-end">
            <div class="col-md-9">
                <label for="searchId" class="form-label">Enter Reservation Number</label>
                <input type="text" class="form-control" id="searchId" placeholder="e.g. RES-101">
            </div>
            <div class="col-md-3">
                <button id="btnSearch" class="btn btn-primary w-100 py-2"><i class="bi bi-search"></i> Search</button>
            </div>
        </div>
    </div>

    <div id="resultArea" class="mb-5"></div>

    <div class="card p-4">
        <h4>All Reservations</h4>
        <div class="table-responsive">
            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>Reservation No</th>
                        <th>Guest Name</th>
                        <th>Room</th>
                        <th>Dates</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="reservationsTableBody">
                    <tr>
                        <td colspan="6" class="text-center">Loading...</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', loadAllReservations);

        async function loadAllReservations() {
            try {
                const response = await fetch('/api/reservations');
                if (response.ok) {
                    const reservations = await response.json();
                    const tbody = document.getElementById('reservationsTableBody');

                    if (reservations.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="6" class="text-center">No reservations found.</td></tr>';
                        return;
                    }

                    tbody.innerHTML = reservations.map(r =>
                        '<tr>' +
                        '<td>' + r.reservationNo + '</td>' +
                        '<td>' + r.guestName + '</td>' +
                        '<td>' + r.roomType + ' (' + (r.roomNumber || 'N/A') + ')</td>' +
                        '<td>' + r.checkInDate + ' to ' + r.checkOutDate + '</td>' +
                        '<td><span class="badge bg-success">Confirmed</span></td>' +
                        '<td>' +
                        '<button class="btn btn-sm btn-outline-primary" onclick="viewDetails(\'' + r.reservationNo + '\')">View</button>' +
                        ' <a href="/billing?no=' + r.reservationNo + '" class="btn btn-sm btn-outline-secondary">Bill</a>' +
                        '</td>' +
                        '</tr>'
                    ).join('');
                }
            } catch (err) {
                console.error('Failed to load reservations', err);
            }
        }

        async function viewDetails(id) {
            document.getElementById('searchId').value = id;
            document.getElementById('btnSearch').click();
            window.scrollTo(0, 0);
        }

        document.getElementById('btnSearch').addEventListener('click', async () => {
            const id = document.getElementById('searchId').value;
            if (!id) return;

            const resultArea = document.getElementById('resultArea');
            resultArea.innerHTML = '<div class="text-center p-5"><div class="spinner-border text-primary" role="status"></div> Loading...</div>';

            try {
                const response = await fetch('/api/reservations/' + id);
                if (response.ok) {
                    const data = await response.json();
                    resultArea.innerHTML =
                        '<div class="card p-4 mx-auto border-primary bg-light" style="max-width: 700px;">' +
                        '<div class="d-flex justify-content-between align-items-center mb-4">' +
                        '<h3 class="text-teal m-0">Booking: ' + data.reservationNo + '</h3>' +
                        '<div>' +
                        '<button onclick="deleteReservation(\'' + data.reservationNo + '\')" class="btn btn-danger btn-sm"><i class="bi bi-trash"></i> Cancel</button>' +
                        '</div>' +
                        '</div>' +
                        '<div class="row row-cols-2 g-4">' +
                        '<div><label class="text-muted small d-block">Guest Name</label><strong>' + data.guestName + '</strong></div>' +
                        '<div><label class="text-muted small d-block">Contact</label><strong>' + data.contactNo + '</strong></div>' +
                        '<div><label class="text-muted small d-block">Room</label><strong>' + data.roomType + ' - ' + (data.roomNumber || 'N/A') + '</strong></div>' +
                        '<div><label class="text-muted small d-block">Total Nights</label><strong>' + data.totalNights + '</strong></div>' +
                        '<div><label class="text-muted small d-block">Check-in</label><strong>' + new Date(data.checkInDate).toLocaleString() + '</strong></div>' +
                        '<div><label class="text-muted small d-block">Check-out</label><strong>' + new Date(data.checkOutDate).toLocaleString() + '</strong></div>' +
                        '</div>' +
                        '<hr class="my-4">' +
                        '<div class="d-flex justify-content-between align-items-center">' +
                        '<h4 class="m-0">Total: ' + data.totalAmount.toLocaleString() + ' LKR</h4>' +
                        '<a href="/billing?no=' + data.reservationNo + '" class="btn btn-primary"><i class="bi bi-receipt"></i> Generate Bill</a>' +
                        '</div>' +
                        '</div>';
                } else {
                    resultArea.innerHTML = '<div class="alert alert-warning text-center">Reservation not found. Please check the ID.</div>';
                }
            } catch (err) {
                resultArea.innerHTML = '<div class="alert alert-danger text-center">Failed to fetch reservation details.</div>';
            }
        });

        async function deleteReservation(id) {
            if (!confirm('Are you sure you want to cancel this reservation? This action cannot be undone.')) return;

            try {
                const response = await fetch('/api/reservations/' + id, { method: 'DELETE' });
                if (response.ok) {
                    alert('Reservation cancelled successfully.');
                    window.location.reload();
                } else {
                    alert('Failed to cancel reservation.');
                }
            } catch (e) {
                alert('Error processing cancellation.');
            }
        }
    </script>

    <%@ include file="footer.jsp" %>