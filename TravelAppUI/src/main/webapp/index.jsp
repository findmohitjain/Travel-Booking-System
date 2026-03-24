<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cab Booking</title>

<style>
  #map {
    height: 300px;
    width: 100%;
    margin-top: 10px;
  }
</style>

<script src="https://maps.googleapis.com/maps/api/js?key=booking-482108&libraries=places"></script>

<script>
let pickupAutocomplete, dropAutocomplete;

function initMap() {
    const center = { lat: 28.6139, lng: 77.2090 }; // Delhi

    const map = new google.maps.Map(document.getElementById("map"), {
        zoom: 12,
        center: center
    });

    pickupAutocomplete = new google.maps.places.Autocomplete(
        document.getElementById("pickup")
    );

    dropAutocomplete = new google.maps.places.Autocomplete(
        document.getElementById("drop")
    );
}

function calculateFare() {
    let pickup = document.getElementById("pickup").value;
    let drop = document.getElementById("drop").value;

    if (pickup === "" || drop === "") {
        alert("Please select pickup and drop locations");
        return false;
    }

    const service = new google.maps.DistanceMatrixService();
    service.getDistanceMatrix(
        {
            origins: [pickup],
            destinations: [drop],
            travelMode: google.maps.TravelMode.DRIVING,
        },
        function (response, status) {
            if (status === "OK") {
                let distanceText = response.rows[0].elements[0].distance.text;
                let distanceValue = response.rows[0].elements[0].distance.value; // meters

                let km = distanceValue / 1000;
                let farePerKm = 12; // ₹12 per KM
                let fare = km * farePerKm;

                document.getElementById("distance").value = km.toFixed(2) + " KM";
                document.getElementById("fare").value = "₹ " + fare.toFixed(2);
            }
        }
    );
    return false;
}

window.onload = initMap;
</script>

</head>

<body>

<h2>Cab Booking</h2>

<form onsubmit="return calculateFare();">

    Pickup Location:
    <input type="text" id="pickup" name="pickup" placeholder="Select pickup location"><br><br>

    Drop Location:
    <input type="text" id="drop" name="drop" placeholder="Select drop location"><br><br>

    Distance:
    <input type="text" id="distance" readonly><br><br>

    Fare:
    <input type="text" id="fare" readonly><br><br>

    <input type="submit" value="Calculate Fare">
</form>

<div id="map"></div>

</body>
</html>
