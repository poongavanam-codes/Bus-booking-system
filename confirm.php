<?php
include 'db.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $bus_id = intval($_POST['bus_id']);
    $customer_name = $conn->real_escape_string($_POST['customer_name']);
    $seats_selected = explode(",", $_POST['seats_selected']);

    if (count($seats_selected) == 0 || empty($customer_name)) {
        die("Invalid booking request.");
    }

    // Check availability
    $seat_placeholders = implode("','", array_map([$conn, 'real_escape_string'], $seats_selected));
    $query = "SELECT seat_number FROM seats 
              WHERE bus_id = $bus_id AND seat_number IN ('$seat_placeholders') AND is_booked = 0";
    $result = $conn->query($query);

    if ($result->num_rows !== count($seats_selected)) {
        die("One or more selected seats are no longer available.");
    }

    // Proceed with booking
    $conn->begin_transaction();

    try {
        // Insert into bookings
        $stmt = $conn->prepare("INSERT INTO bookings (bus_id, customer_name, seats_booked) VALUES (?, ?, ?)");
        $seats_count = count($seats_selected);
        $stmt->bind_param("isi", $bus_id, $customer_name, $seats_count);
        $stmt->execute();
        $booking_id = $stmt->insert_id;
        $stmt->close();

        // Update seats
        foreach ($seats_selected as $seat) {
            $seat = $conn->real_escape_string($seat);
            $conn->query("UPDATE seats SET is_booked = 1, booking_id = $booking_id 
                          WHERE bus_id = $bus_id AND seat_number = '$seat'");
        }

        // Update available_seats count
        $conn->query("UPDATE buses SET available_seats = available_seats - $seats_count WHERE id = $bus_id");

        $conn->commit();

        echo "<h3>Booking Successful!</h3>";
        echo "<p>Booking ID: $booking_id</p>";
        echo "<p>Name: $customer_name</p>";
        echo "<p>Bus ID: $bus_id</p>";
        echo "<p>Seats Booked: " . implode(", ", $seats_selected) . "</p>";
        echo "<a href='index.php'>Go Back</a>";

    } catch (Exception $e) {
        $conn->rollback();
        echo "Booking failed: " . $e->getMessage();
    }
}
?>
