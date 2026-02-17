<%@ include file="header.jsp" %>

    <div
        class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
        <h1 class="h2">New Reservation</h1>
    </div>

    <style>
        .room-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(60px, 1fr));
            gap: 15px;
            margin-top: 15px;
        }

        .room-box {
            padding: 15px;
            text-align: center;
            border: 2px solid #dee2e6;
            border-radius: 12px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.2s ease-in-out;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
            background-color: #fff;
        }

        .room-box:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .room-box.available {
            border-color: #198754;
            color: #198754;
        }

        .room-box.available:hover {
            background-color: #e8f5e9;
        }

        .room-box.booked {
            background-color: #f8d7da;
            border-color: #f5c6cb;
            color: #721c24;
            cursor: not-allowed;
            opacity: 0.6;
        }

        .room-box.selected {
            background-color: #0d6efd;
            color: white;
            border-color: #0d6efd;
            box-shadow: 0 0 0 4px rgba(13, 110, 253, 0.25);
            transform: scale(1.05);
        }

        .summary-card {
            background-color: #f8f9fa;
            border-radius: 12px;
            border: 1px solid #e9ecef;
        }
    </style>

    <div class="container py-4">
        <div class="d-flex justify-content-between align-items-center mb-4 border-bottom pb-2">
            <h1 class="h2 text-dark">New Reservation</h1>
            <span class="text-muted small"><i class="bi bi-clock"></i> <span id="clock"></span></span>
        </div>

        <div class="row g-4">
            <!-- Form Section -->
            <div class="col-lg-8">
                <div class="card shadow-sm border-0">
                    <div class="card-body p-4">
                        <form id="reservationForm">
                            <h5 class="card-title mb-3 text-primary">Guest Details</h5>
                            <div class="row g-3 mb-4">
                                <div class="col-md-6">
                                    <label for="guestName" class="form-label">Full Name <span
                                            class="text-danger">*</span></label>
                                    <input type="text" class="form-control" id="guestName" name="guestName"
                                        placeholder="e.g. John Doe" required>
                                </div>
                                <div class="col-md-6">
                                    <label for="contactNo" class="form-label">Contact Number <span
                                            class="text-danger">*</span></label>
                                    <input type="tel" class="form-control" id="contactNo" name="contactNo"
                                        placeholder="07xxxxxxxx" required>
                                    <div class="form-text">10-15 digits only.</div>
                                </div>
                                <div class="col-12">
                                    <label for="address" class="form-label">Address</label>
                                    <textarea class="form-control" id="address" name="address" rows="2"
                                        placeholder="Start typing address..."></textarea>
                                </div>
                            </div>

                            <h5 class="card-title mb-3 text-primary">Booking Details</h5>
                            <div class="row g-3">
                                <div class="col-12">
                                    <label for="roomType" class="form-label">Room Type <span
                                            class="text-danger">*</span></label>
                                    <select id="roomType" name="roomType" class="form-select form-select-lg" required
                                        onchange="updateUI()">
                                        <option value="STANDARD" data-price="15000">Standard Room (15,000 LKR/night)
                                        </option>
                                        <option value="DELUXE" data-price="25000">Deluxe Room (25,000 LKR/night)
                                        </option>
                                        <option value="SUITE" data-price="40000">Suite (40,000 LKR/night)</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label for="checkInDate" class="form-label">Check-in <span
                                            class="text-danger">*</span></label>
                                    <input type="datetime-local" class="form-control" id="checkInDate"
                                        name="checkInDate" required onchange="updateUI()">
                                </div>
                                <div class="col-md-6">
                                    <label for="checkOutDate" class="form-label">Check-out <span
                                            class="text-danger">*</span></label>
                                    <input type="datetime-local" class="form-control" id="checkOutDate"
                                        name="checkOutDate" required onchange="updateUI()">
                                </div>
                            </div>

                            <div class="mt-4">
                                <label class="form-label fw-bold">Select Room <span class="text-danger">*</span></label>
                                <div id="roomGrid" class="room-grid p-3 bg-light rounded text-center">
                                    <div class="text-muted fst-italic py-3">Select dates to view availability...</div>
                                </div>
                                <input type="hidden" id="roomNumber" name="roomNumber" required>
                                <div id="roomSelectionError" class="text-danger small mt-1" style="display:none;">Please
                                    select a room.</div>
                            </div>

                            <div class="mt-4 text-end">
                                <button type="button" class="btn btn-light me-2"
                                    onclick="location.reload()">Reset</button>
                                <button type="submit" class="btn btn-primary px-5 fw-bold shadow-sm">Confirm
                                    Booking</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Summary Section -->
            <div class="col-lg-4">
                <div class="card summary-card sticky-top shadow-sm border-0" style="top: 20px;">
                    <div class="card-body p-4">
                        <h5 class="card-title text-dark mb-4">Booking Summary</h5>

                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Room Type:</span>
                            <span class="fw-bold" id="summaryType">-</span>
                        </div>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Room No:</span>
                            <span class="fw-bold text-primary" id="summaryRoom">-</span>
                        </div>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Nights:</span>
                            <span class="fw-bold" id="summaryNights">0</span>
                        </div>
                        <div class="d-flex justify-content-between mb-3">
                            <span class="text-muted">Rate:</span>
                            <span><span id="summaryRate">0</span> LKR</span>
                        </div>

                        <hr>

                        <div class="d-flex justify-content-between align-items-center">
                            <span class="h6 mb-0">Total Estimate:</span>
                            <span class="h4 mb-0 text-success"><span id="summaryTotal">0</span> LKR</span>
                        </div>
                        <div class="mt-2 text-muted small fst-italic text-end">*Includes taxes</div>
                    </div>
                </div>
                <div id="responseMessage" class="mt-3"></div>
            </div>
        </div>
    </div>

    <script>
        // --- Initialization ---
        document.addEventListener('DOMContentLoaded', () => {
            setInterval(() => document.getElementById('clock').innerText = new Date().toLocaleTimeString(), 1000);

            // Set Default Dates (Today & Tomorrow)
            const now = new Date();
            const tomorrow = new Date(now);
            tomorrow.setDate(tomorrow.getDate() + 1);

            // Format to YYYY-MM-DDTHH:mm
            const formatDateTime = (date) => {
                date.setSeconds(0, 0);
                return date.toISOString().slice(0, 16); // Remove seconds/timezone
            };

            // Offset timezone for correct local string input
            const toLocalISO = (date) => {
                const off = date.getTimezoneOffset() * 60000;
                return new Date(date - off).toISOString().slice(0, 16);
            };

            // Use local time for inputs
            const localNow = new Date();
            const localTmrw = new Date(localNow);
            localTmrw.setDate(localTmrw.getDate() + 1);

            const checkInInput = document.getElementById('checkInDate');
            const checkOutInput = document.getElementById('checkOutDate');

            checkInInput.value = toLocalISO(localNow);
            checkInInput.min = toLocalISO(localNow).split('T')[0] + 'T00:00'; // Prevent past dates

            checkOutInput.value = toLocalISO(localTmrw);
            checkOutInput.min = toLocalISO(localNow).split('T')[0] + 'T00:00';

            // Initial Load
            updateUI();
        });

        // --- Core Logic ---
        const roomRanges = {
            'STANDARD': { start: 101, end: 110 },
            'DELUXE': { start: 201, end: 210 },
            'SUITE': { start: 301, end: 310 }
        };

        // Combined function to handle UI updates & Grid loading
        async function updateUI() {
            calculateSummary();
            await loadRoomGrid();
        }

        async function loadRoomGrid() {
            const roomType = document.getElementById('roomType').value;
            const checkIn = document.getElementById('checkInDate').value;
            const checkOut = document.getElementById('checkOutDate').value;
            const grid = document.getElementById('roomGrid');
            const roomInput = document.getElementById('roomNumber');

            // Clear current selection if room type changes
            // But if refreshing grid, try to keep selection if valid? 
            // For simplicity, we reset selection on grid reload to avoid conflicts.
            // roomInput.value = ''; 
            // document.getElementById('summaryRoom').innerText = '-';

            if (!roomType || !checkIn || !checkOut) {
                grid.innerHTML = '<div class="text-muted py-3">Select dates to view availability.</div>';
                return;
            }

            // Show loading state
            grid.innerHTML = '<div class="spinner-border text-primary" role="status"></div>';

            try {
                // String concatenation for URL param construction
                const response = await fetch('/api/reservations/booked?checkIn=' + checkIn + '&checkOut=' + checkOut + '&type=' + roomType);
                if (!response.ok) throw new Error('API Error');

                const bookedRooms = await response.json();
                grid.innerHTML = '';

                const range = roomRanges[roomType];
                const currentSelection = roomInput.value;
                let selectionStillValid = false;

                for (let i = range.start; i <= range.end; i++) {
                    const roomNum = i.toString();
                    const isBooked = bookedRooms.includes(roomNum);

                    const box = document.createElement('div');
                    let classes = 'room-box';

                    if (isBooked) {
                        classes += ' booked';
                        box.innerHTML = roomNum + '<br><small class="text-muted" style="font-size:0.7em">BOOKED</small>';
                    } else {
                        classes += ' available';
                        box.textContent = roomNum;

                        // Persist selection if cleaner
                        if (currentSelection === roomNum) {
                            classes += ' selected';
                            selectionStillValid = true;
                        }

                        box.onclick = () => selectRoom(box, roomNum);
                    }
                    box.className = classes;
                    grid.appendChild(box);
                }

                if (!selectionStillValid) {
                    roomInput.value = '';
                    document.getElementById('summaryRoom').innerText = '-';
                }

            } catch (error) {
                console.error(error);
                grid.innerHTML = '<div class="text-danger py-3">Failed to load availability.</div>';
            }
        }

        function selectRoom(element, number) {
            document.querySelectorAll('.room-box').forEach(b => b.classList.remove('selected'));
            element.classList.add('selected');

            document.getElementById('roomNumber').value = number;
            document.getElementById('summaryRoom').innerText = number;
            document.getElementById('roomSelectionError').style.display = 'none';
        }

        function calculateSummary() {
            const typeSelect = document.getElementById('roomType');
            const checkIn = new Date(document.getElementById('checkInDate').value);
            const checkOut = new Date(document.getElementById('checkOutDate').value);

            if (!typeSelect.value || isNaN(checkIn) || isNaN(checkOut)) return;

            // Details
            const pricePerNight = parseInt(typeSelect.options[typeSelect.selectedIndex].getAttribute('data-price'));
            document.getElementById('summaryType').innerText = typeSelect.options[typeSelect.selectedIndex].text.split('(')[0];
            document.getElementById('summaryRate').innerText = pricePerNight.toLocaleString();

            // Nights Calc
            let timeDiff = checkOut - checkIn;
            let days = Math.ceil(timeDiff / (1000 * 3600 * 24));
            if (days <= 0) days = 1; // Minimum 1 night billing logic

            document.getElementById('summaryNights').innerText = days;

            // Total Calc
            let total = days * pricePerNight;

            // Discount Logic (Match backend: >5 nights = 5% off)
            if (days >= 5) {
                total = total * 0.95;
            }

            document.getElementById('summaryTotal').innerText = total.toLocaleString();
        }

        // --- Form Submission (Validation + API) ---
        document.getElementById('reservationForm').addEventListener('submit', async (e) => {
            e.preventDefault();

            // 1. Contact Validation
            const contactNo = document.getElementById('contactNo').value;
            if (!/^\d{10,15}$/.test(contactNo)) {
                alert('Invalid Contact: Must be 10-15 digits.');
                return;
            }

            // 2. Room Validation
            const roomNumber = document.getElementById('roomNumber').value;
            if (!roomNumber) {
                document.getElementById('roomSelectionError').style.display = 'block';
                // Shake effect or scroll to grid could go here
                alert('Please select a room.');
                return;
            }

            // 3. Date Validation (Basic overlap check is in backend, reasonable sanity check here)
            const checkIn = new Date(document.getElementById('checkInDate').value);
            const checkOut = new Date(document.getElementById('checkOutDate').value);

            // Reset hours for pure date comparison of "past" check (Allowing today)
            const today = new Date();
            today.setHours(0, 0, 0, 0);

            if (checkIn < today) {
                alert('Date Error: Check-in cannot be in the past.');
                return;
            }
            if (checkOut <= checkIn) {
                alert('Date Error: Check-out must be after check-in.');
                return;
            }

            // Prepare Data
            const formData = new FormData(e.target);
            const data = Object.fromEntries(formData.entries());
            const msgDiv = document.getElementById('responseMessage');

            // Show Loading
            msgDiv.innerHTML = `
                <div class="alert alert-info d-flex align-items-center">
                    <div class="spinner-border spinner-border-sm me-2"></div>
                    <div>Processing Reservation...</div>
                </div>`;

            // Submit
            try {
                const response = await fetch('/api/reservations', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(data)
                });

                const result = await response.json();

                if (response.ok) {
                    msgDiv.innerHTML =
                        '<div class="alert alert-success border-0 shadow-sm">' +
                        '<h4 class="alert-heading"><i class="bi bi-check-circle-fill"></i> Success!</h4>' +
                        '<p>Booking confirmed. Reference: <strong>' + result.reservationNo + '</strong></p>' +
                        '<hr>' +
                        '<a href="/billing?no=' + result.reservationNo + '" class="btn btn-success btn-sm fw-bold">Print Invoice</a>' +
                        '</div>';

                    e.target.reset();
                    // Reset UI State
                    const now = new Date();
                    document.getElementById('checkInDate').value = new Date(now - now.getTimezoneOffset() * 60000).toISOString().slice(0, 16);
                    updateUI();

                } else {
                    // Handle Errors
                    let errorHtml = '<strong>Validation Failed:</strong><ul>';
                    if (result.errors) {
                        for (const [key, value] of Object.entries(result.errors)) {
                            errorHtml += '<li>' + value + '</li>';
                        }
                    } else {
                        errorHtml += '<li>' + (result.message || result.error || 'Unknown Error') + '</li>';
                    }
                    errorHtml += '</ul>';

                    msgDiv.innerHTML = '<div class="alert alert-danger shadow-sm">' + errorHtml + '</div>';
                }
            } catch (err) {
                console.error(err);
                msgDiv.innerHTML = '<div class="alert alert-danger">Network Error: Could not connect to server.</div>';
            }
        });
    </script>

    <%@ include file="footer.jsp" %>