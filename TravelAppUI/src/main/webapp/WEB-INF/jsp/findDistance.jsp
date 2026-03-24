<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Distance Finder & Fare Calculator</title>

<style>
body {
    font-family: Arial;
    background: #f5f5f5;
}

.container {
    width: 420px;
    margin: 50px auto;
    background: white;
    padding: 20px;
    border-radius: 8px;
}

input, button {
    width: 100%;
    padding: 10px;
    margin-top: 10px;
}

.suggestions {
    border: 1px solid #ccc;
    max-height: 150px;
    overflow-y: auto;
    display: none;
    background: #fff;
}

.suggestions div {
    padding: 8px;
    cursor: pointer;
}

.suggestions div:hover {
    background: #eee;
}

#fareContainer {
    margin-top: 15px;
    padding: 10px;
    background: #f0f0f0;
    border-radius: 5px;
}
</style>
</head>

<body>

<div class="container">
    <h3>Distance Finder & Fare Calculator</h3>

    <input type="text" id="source" placeholder="Enter Source">
    <div id="sourceList" class="suggestions"></div>

    <input type="text" id="destination" placeholder="Enter Destination">
    <div id="destinationList" class="suggestions"></div>

    <button onclick="calculateDistance()">Get Distance & Fare</button>

    <div id="fareContainer" style="display:none;">
        <p id="result"></p>
        <p><b>Fare:</b> ₹<span id="fare"></span></p>
        <button id="bookBtn" onclick="bookRide()">Book</button>
        <button id="cancelBtn" onclick="cancelRide()">Cancel</button>
        <p id="status" style="font-weight:bold; color:green;"></p>
    </div>
</div>

<script>
// FREE OpenStreetMap auto-suggestion
async function searchPlace(query, listId) {
    if (query.length < 3) return;

    const url = "https://nominatim.openstreetmap.org/search?format=json&q=" + encodeURIComponent(query);
    const response = await fetch(url);
    const data = await response.json();

    const list = document.getElementById(listId);
    list.innerHTML = "";
    list.style.display = "block";

    data.forEach(place => {
        const div = document.createElement("div");
        div.textContent = place.display_name;
        div.onclick = () => {
            document.getElementById(listId.replace("List","")).value = place.display_name;
            list.style.display = "none";
        };
        list.appendChild(div);
    });
}

// Input listeners
document.getElementById("source").addEventListener("input", e => {
    searchPlace(e.target.value, "sourceList");
});

document.getElementById("destination").addEventListener("input", e => {
    searchPlace(e.target.value, "destinationList");
});

let currentFare = 0;

// Calculate Distance & Fare
function calculateDistance() {
    const from = document.getElementById("source").value;
    const to = document.getElementById("destination").value;

    if (!from || !to) {
        alert("Please select both locations");
        return;
    }

    fetch("/api/location/distance?from=" + encodeURIComponent(from) + "&to=" + encodeURIComponent(to))
        .then(response => {
            if (!response.ok) throw new Error("HTTP error " + response.status);
            return response.json();
        })
        .then(data => {
            const element = data.rows[0].elements[0];
            document.getElementById("result").innerHTML =
                "<b>From:</b> " + data.origin_addresses[0] + "<br>" +
                "<b>To:</b> " + data.destination_addresses[0] + "<br>" +
                "<b>Distance:</b> " + element.distance.text + "<br>" +
                "<b>Duration:</b> " + element.duration.text;

            // Extract km value and calculate fare (5 rs per km)
            const distanceInKm = element.distance.value / 1000; // API returns meters
            currentFare = (distanceInKm * 5).toFixed(2);
            document.getElementById("fare").innerText = currentFare;

            document.getElementById("fareContainer").style.display = "block";
            document.getElementById("status").innerText = "";
        })
        .catch(error => {
            console.error(error);
            alert("Error calling distance API");
        });
}

// Book ride
function bookRide() {
    document.getElementById("status").style.color = "green";
    document.getElementById("status").innerText = "Ride Booked! Total Fare: ₹" + currentFare;
}

// Cancel ride
function cancelRide() {
    document.getElementById("status").style.color = "red";
    document.getElementById("status").innerText = "Ride Cancelled!";
    document.getElementById("fareContainer").style.display = "none";
}
</script>

</body>
</html>
