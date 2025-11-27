<?php include 'db.php';
$bus_id = $_GET['id'] ?? 0;
$bus = $conn->query("SELECT * FROM buses WHERE id = $bus_id")->fetch_assoc();
if (!$bus) { echo "Bus not found."; exit; }
$seats = $conn->query("SELECT * FROM seats WHERE bus_id = $bus_id ORDER BY seat_number");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book Seat - <?= htmlspecialchars($bus['bus_name']) ?></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .seat { width: 50px; height: 50px; margin: 5px; text-align: center; line-height: 50px; border-radius: 5px; cursor: pointer; }
        .available { background-color: #28a745; color: white; }
        .booked { background-color: #ccc; cursor: not-allowed; }
        .selected { background-color: #ffc107; }
    </style>
    <script>
    document.addEventListener("DOMContentLoaded", () => {
        const seats = document.querySelectorAll(".seat.available");
        const selectedSeats = document.getElementById("selected_seats");
        let selected = [];
        seats.forEach(seat => {
            seat.addEventListener("click", () => {
                const sn = seat.dataset.seat;
                if (selected.includes(sn)) {
                    selected = selected.filter(s => s !== sn);
                    seat.classList.remove("selected");
                } else {
                    selected.push(sn);
                    seat.classList.add("selected");
                }
                selectedSeats.value = selected.join(",");
            });
        });
    });
    </script>
</head>
<body class="bg-light">
<div class="container mt-5">
    <h3>Book Seats on <?= htmlspecialchars($bus['bus_name']) ?></h3>
    <p><strong>From:</strong> <?= $bus['from_city'] ?> | <strong>To:</strong> <?= $bus['to_city'] ?> | 
    <strong>Departure:</strong> <?= $bus['departure_time'] ?></p>

    <h5>Select Your Seats:</h5>
    <div class="d-flex flex-wrap" style="max-width: 300px;">
        <?php while ($seat = $seats->fetch_assoc()): ?>
            <div class="seat <?= $seat['is_booked'] ? 'booked' : 'available' ?>" 
                 data-seat="<?= $seat['seat_number'] ?>">
                <?= $seat['seat_number'] ?>
            </div>
        <?php endwhile; ?>
    </div>

    <form action="confirm.php" method="post" class="mt-4">
        <input type="hidden" name="bus_id" value="<?= $bus_id ?>">
        <input type="hidden" name="seats_selected" id="selected_seats">
        <div class="mb-3">
            <label class="form-label">Your Name</label>
            <input type="text" name="customer_name" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-primary">Confirm Booking</button>
        <a href="index.php" class="btn btn-secondary">Back</a>
    </form>
</div>
</body>
</html>
