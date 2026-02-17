<%@ include file="header.jsp" %>

    <div
        class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
        <h1 class="h2">New Reservation</h1>
    </div>

    <style>
        .room-grid {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 10px;
            margin-top: 10px;
        }

        .room-box {
            padding: 15px;
            text-align: center;
            border: 2px solid #ccc;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s;
        }

        .room-box.available {
            background-color: #d4edda;
            border-color: #c3e6cb;
            color: #155724;
        }

        .room-box.booked {
            background-color: #f8d7da;
            border-color: #f5c6cb;
            color: #721c24;
            cursor: not-allowed;
            opacity: 0.7;
        }

        .room-box.selected {
            background-color: #00695c;
            color: white;
            border-color: #004d40;
            transform: scale(1.05);
        }

        .room-box.locked {
            background-color: #e9ecef;
            color: #6c757d;
            cursor: not-allowed;
        }
    </style>

    <div class="card container p-4">
        <form id="reservationForm">
            <div class="row g-3">
                <!-- Reservation Number is auto-generated -->
                <div class="col-md-6">
                    <label for="guestName" class="form-label">Guest Full Name</label>
                    <input type="text" class="form-control" id="guestName" name="guestName" required>
                </div>
                <div class="col-md-6">
                    <label for="contactNo" class="form-label">Contact Number</label>
                    <input type="text" class="form-control" id="contactNo" name="contactNo" required>
                    <small class="text-muted">10-15 digits only.</small>
                </div>
                <div class="col-12">
                    <label for="address" class="form-label">Address</label>
                    <textarea class="form-control" id="address" name="address" rows="2"></textarea>
                </div>

                <div class="col-md-4">
                    <label for="roomType" class="form-label">Room Type</label>
                    <select id="roomType" name="roomType" class="form-select" required onchange="loadRoomGrid()">
                        <option value="STANDARD">Standard (15,000 LKR)</option>
                        <option value="DELUXE">Deluxe (25,000 LKR)</option>
                        <option value="SUITE">Suite (40,000 LKR)</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <label for="checkInDate" class="form-label">Check-in Date & Time</label>
                    <input type="datetime-local" class="form-control" id="checkInDate" name="checkInDate" required
                        onchange="loadRoomGrid()">
                </div>
                <div class="col-md-4">
                    <label for="checkOutDate" class="form-label">Check-out Date & Time</label>
                    <input type="datetime-local" class="form-control" id="checkOutDate" name="checkOutDate" required
                        onchange="loadRoomGrid()">
                </div>

                <div class="col-12">
                    <label class="form-label">Select Room to Lock</label>
                    <div id="roomGrid" class="room-grid">
                        <div class="text-muted">Select dates and room type to view availability.</div>
                    </div>
                    <input type="hidden" id="roomNumber" name="roomNumber" required>
                </div>

                <div class="col-12 mt-4">
                    <button type="submit" class="btn btn-primary px-5 py-2">Confirm Booking</button>
                </div>
            </div>
        </form>
        <div id="responseMessage" class="mt-3"></div>
    </div>

    <script>
        const roomRanges = {
            'STANDARD': { start: 101, end: 110 },
            'DELUXE': { start: 201, end: 210 },
            'SUITE': { start: 301, end: 310 }
        };

        async function loadRoomGrid() {
            const roomType = document.getElementById('roomType').value;
            const checkIn = document.getElementById('checkInDate').value;
            const checkOut = document.getElementById('checkOutDate').value;
            const grid = document.getElementById('roomGrid');
            const roomInput = document.getElementById('roomNumber');

            roomInput.value = ''; // Reset selection

            if (!roomType || !checkIn || !checkOut) {
                grid.innerHTML = '<div class="text-muted">Select dates and room type to view availability.</div>';
                return;
            }

            // Fetch booked rooms
            try {
                // Formatting DateTime for API if needed, standard input value is ISO-like (YYYY-MM-DDTHH:mm)
                // Spring Boot expects ISO.DATE_TIME which matches input value format.
                // Using string concatenation to avoid JSP EL conflict
                const response = await fetch('/api/reservations/booked?checkIn=' + checkIn + '&checkOut=' + checkOut + '&type=' + roomType);
                if (!response.ok) throw new Error('Network response was not ok');

                const bookedRooms = await response.json();

                grid.innerHTML = '';
                const range = roomRanges[roomType];

                for (let i = range.start; i <= range.end; i++) {
                    const roomNum = i.toString();
                    const isBooked = bookedRooms.includes(roomNum);

                    const box = document.createElement('div');
                    box.className = 'room-box ' + (isBooked ? 'booked' : 'available');
                    box.textContent = roomNum;

                    if (isBooked) {
                        box.innerHTML += '<br><small>Reserved</small>';
                    } else {
                        box.onclick = () => selectRoom(box, roomNum);
                    }
                    grid.appendChild(box);
                }
            } catch (error) {
                console.error('Error fetching availability:', error);
                grid.innerHTML = '<div class="text-danger">Error loading availability.</div>';
            }
        }

        function selectRoom(element, number) {
            document.querySelectorAll('.room-box').forEach(b => b.classList.remove('selected'));
            element.classList.add('selected');
            document.getElementById('roomNumber').value = number;
        }

        document.getElementById('reservationForm').addEventListener('submit', async (e) => {
            e.preventDefault();

            // Client-side Validation
            const contactNo = document.getElementById('contactNo').value;
            const phoneRegex = /^\d{10,15}$/;
            if (!phoneRegex.test(contactNo)) {
                alert('Contact number must be between 10 and 15 digits.');
                return;
            }

            const checkIn = new Date(document.getElementById('checkInDate').value);
            const checkOut = new Date(document.getElementById('checkOutDate').value);

            // Create "Today" date object at 00:00:00
            const today = new Date();
            today.setHours(0, 0, 0, 0);

            if (checkIn < today) {
                alert('Check-in date cannot be in the past (before today).');
                return;
            }

            if (checkOut <= checkIn) {
                alert('Check-out date must be after check-in date.');
                return;
            }

            const roomNumber = document.getElementById('roomNumber').value;
            if (!roomNumber) {
                alert('Please select a room from the grid.');
                return;
            }

            const formData = new FormData(e.target);
            const data = Object.fromEntries(formData.entries());

            const msgDiv = document.getElementById('responseMessage');
            msgDiv.innerHTML = '<div class="spinner-border text-primary" role="status"></div> Processing...';

            try {
                const response = await fetch('/api/reservations', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(data)
                });

                const result = await response.json();

                if (response.ok) {
                    msgDiv.innerHTML = '<div class="alert alert-success"><h3>RESERVED</h3>Reservation confirmed! <br> Ref: ' + result.reservationNo + ' <br> <a href="/billing?no=' + result.reservationNo + '" class="btn btn-dark mt-2">Print Bill</a></div>';
                    e.target.reset();
                    document.getElementById('roomGrid').innerHTML = '';
                    document.getElementById('roomNumber').value = '';
                } else {
                    // Handle Validation Errors
                    let errorMsg = 'Validation Error';
                    if (result.errors) {
                        // result.errors is a Map { field: message }
                        errorMsg = '<ul>';
                        for (const [key, value] of Object.entries(result.errors)) {
                            errorMsg += '<li>' + value + '</li>';
                        }
                        errorMsg += '</ul>';
                    } else if (result.error) {
                        errorMsg = result.error;
                    } else if (result.message) {
                        errorMsg = result.message;
                    }
                    msgDiv.innerHTML = '<div class="alert alert-danger">' + errorMsg + '</div>';
                }
            } catch (err) {
                msgDiv.innerHTML = '<div class="alert alert-danger">An error occurred while saving the reservation.</div>';
            }
        });
    </script>

    <%@ include file="footer.jsp" %>