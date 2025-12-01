<?php
function linearSearch($array, $target) {
    for ($i = 0; $i < count($array); $i++) {
        if ($array[$i] == $target) {
            return $i;
        }
    }
    return -1;
}

// Array of 10 elements
$numbers = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100];

$result = "";

if (isset($_POST['submit'])) {
    $searchValue = intval($_POST['value']);
    $index = linearSearch($numbers, $searchValue);

    if ($index != -1) {
        $result = "$searchValue found at index $index.";
    } else {
        $result = "$searchValue not found.";
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Linear Search</title>
</head>
<body>

<h2>Linear Search Program</h2>

<form method="post">
    Enter value to search:
    <input type="number" name="value" required>
    <button type="submit" name="submit">Search</button>
</form>

<p><strong><?php echo $result; ?></strong></p>

</body>
</html>
