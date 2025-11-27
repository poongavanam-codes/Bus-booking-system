<?php include 'db.php'; ?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Bus Booking System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-secondary ">
<div class="container mt-5">
    <h2 class="mb-4">Available Buses</h2>
    <form method="get" class="row g-3 mb-4">
        <div class="col-md-3">
            <input type="text" name="from" class="form-control" placeholder="From City">
        </div>
        <div class="col-md-3">
            <input type="text" name="to" class="form-control" placeholder="To City">
        </div>
        <div class="col-md-3">
            <input type="date" name="date" class="form-control">
        </div>
        <div class="col-md-3">
            <button type="submit" class="btn btn-info  w-100">Search</button>
        </div>
    </form>
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>Bus Name</th>
                <th>From</th>
                <th>To</th>
                <th>Departure</th>
                <th>Seats</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <?php
            $from = $_GET['from'] ?? '';
            $to = $_GET['to'] ?? '';
            $date = $_GET['date'] ?? '';
            $query = "SELECT * FROM buses WHERE 1";
            if ($from) $query .= " AND from_city LIKE '%$from%'";
            if ($to) $query .= " AND to_city LIKE '%$to%'";
            if ($date) $query .= " AND DATE(departure_time) = '$date'";
            $result = $conn->query($query);
            while ($row = $result->fetch_assoc()) {
                echo "<tr>
                    <td>{$row['bus_name']}</td>
                    <td>{$row['from_city']}</td>
                    <td>{$row['to_city']}</td>
                    <td>{$row['departure_time']}</td>
                    <td>{$row['available_seats']}</td>
                    <td><a href='book.php?id={$row['id']}' class='btn btn-success btn-sm'>Book</a></td>
                </tr>";
            }
            ?>
        </tbody>
    </table>
</div>
</body>
</html>
