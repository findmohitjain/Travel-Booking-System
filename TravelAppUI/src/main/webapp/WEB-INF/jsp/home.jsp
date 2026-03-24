<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page isELIgnored="true"%>
<%@ page import="com.simplilearn.travel.entity.User"%>
<%@ page import="com.simplilearn.travel.entity.Booking"%>
<%@ page import="java.util.List"%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
User user = (User) session.getAttribute("user");
if (user == null) {
	//response.sendRedirect("redirect:/booking/login");
	response.sendRedirect(request.getContextPath() + "http://localhost:8080/booking/login");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>


<style>
body {
	margin: 0;
	font-family: Arial;
	background: #f4f6f9;
}

/* Header */
.header {
	background: #2c3e50;
	color: white;
	padding: 15px 30px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.header .user-info {
	font-size: 14px;
}

.header form button {
	background: red;
	border: none;
	padding: 8px 15px;
	color: white;
	cursor: pointer;
	border-radius: 4px;
}

/* Container */
.container {
	width: 420px;
	margin: 40px auto;
	background: white;
	padding: 20px;
	border-radius: 10px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

.container h3 {
	text-align: center;
	margin-bottom: 15px;
}

/* Inputs */
input, button {
	width: 100%;
	padding: 10px;
	margin-top: 10px;
	border-radius: 5px;
	border: 1px solid #ccc;
}

button {
	background: #007bff;
	color: white;
	border: none;
	cursor: pointer;
}

button:hover {
	background: #0056b3;
}

/* MODAL */
.modal {
	display: none;
	position: fixed;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background: rgba(0, 0, 0, 0.5);
}

.modal-content {
	background: white;
	width: 400px;
	margin: 100px auto;
	padding: 40px;
	border-radius: 8px;
}

.close {
	float: right;
	cursor: pointer;
	font-weight: bold;
}

/* Suggestions */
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

/* Fare Box */
#fareContainer {
	margin-top: 15px;
	padding: 10px;
	background: #e9f7ef;
	border-radius: 5px;
}

/* Cancel */
#cancelBtn {
	background: #6c757d;
	margin-top: 10px;
}
</style>
</head>

<body>

	<div class="header">
		<div class="user-info">
			<b><%=user.getName()%></b> |
			<%=user.getUsername()%>
		</div>

		<div style="display: flex; gap: 10px;">
			<a href="#" onclick="openEditModal(<%=user.getId()%>)"
				style="color: white; text-decoration: none; padding: 8px 12px;height:15px;margin-top:10px; background: #17a2b8; border-radius: 4px;">
				Edit Profile </a>

			<form action="logout" method="get">
				<button type="submit">Logout</button>
			</form>
		</div>
	</div>
	<!-- BOOKING CARD -->
	<div class="container">
		<h3>🚕 Book Ride</h3>

		<form action="/booking/book" method="post">

			<input type="text" id="source" name="source"
				placeholder="Enter Source">
			<div id="sourceList" class="suggestions"></div>

			<input type="text" id="destination" name="destination"
				placeholder="Enter Destination">
			<div id="destinationList" class="suggestions"></div>

			<input type="hidden" id="distance" name="distance"> <input
				type="hidden" id="price" name="price">

			<button type="button" onclick="calculateDistance()">Get
				Distance & Fare</button>

			<div id="fareContainer" style="display: none;">
				<p id="result"></p>
				<p>
					<b>Fare:</b> ₹<span id="fare"></span>
				</p>
				<button type="submit">Confirm Booking</button>
			</div>

		</form>


		<p id="status"></p>
	</div>

	<!-- EDIT MODAL -->
	<div class="modal" id="editModal" style="display: none;">
		<div class="modal-content">
			<span class="close" onclick="closeModal()">×</span>
			<h3>Edit User</h3>

			<form action="/booking/updateUser" method="post">

				<!-- hidden ID -->
				<input type="hidden" id="id" name="id"> <input type="text"
					id="username" name="username" placeholder="Username"> <input
					type="password" id="password" name="password"
					placeholder="Password"> <input type="text" id="name"
					name="name" placeholder="Name"> <input type="text"
					id="address" name="address" placeholder="Address"> <input
					type="text" id="email" name="email" placeholder="Email">
					<input
					type="text" id="mobile" name="mobile" placeholder="Mobile">
					
				<input type="date" id="creationdate" name="creationdate">

				<button type="submit">Update</button>
			</form>

		</div>
	</div>
	<!-- CONTENT -->
	<div class="content">
		<h3>My Bookings</h3>

		<table border="1" width="100%" cellpadding="8">
			<tr style="background: #343a40; color: white;">
				<th>Booking ID</th>
				<th>Source</th>
				<th>Destination</th>
				<th>Price</th>
				<th>Status</th>
				<th>Action</th>
			</tr>

			<%
			List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
			if (bookings != null && !bookings.isEmpty()) {
				for (Booking b : bookings) {
			%>
			<tr>
				<td><%=b.getBookingId()%></td>
				<td><%=b.getSource()%></td>
				<td><%=b.getDestination()%></td>
				<td>₹<%=b.getPrice()%></td>

				<td><span
					style="padding:4px 8px;border-radius:4px;color:white;
            background:<%="BOOKED".equals(b.getStatus()) ? "green" : "CANCELLED".equals(b.getStatus()) ? "red" : "gray"%>">
						<%=b.getStatus()%>
				</span></td>

				<td>
					<%
					if ("BOOKED".equals(b.getStatus())) {
					%>
					<form action="<%=request.getContextPath()%>/booking/updateBooking"
						method="post" style="display: inline;">

						<input type="hidden" name="bookingId"
							value="<%=b.getBookingId()%>"> <input type="hidden"
							name="status" value="CANCELLED">

						<button type="submit"
							style="background: red; color: white; border: none; padding: 6px 10px; border-radius: 4px; cursor: pointer;">
							Cancel</button>
					</form> <%
 } else {
 %> — <%
 }
 %>
				</td>
			</tr>

			<%
			}
			} else {
			%>
			<tr>
				<td colspan="5" style="text-align: center;">No bookings found</td>
			</tr>
			<%
			}
			%>
		</table>


	</div>


	<script>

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

//Calculate Distance & Fare (Dynamic)
function calculateDistance() {
    const from = document.getElementById("source").value;
    const to = document.getElementById("destination").value;

    if (!from || !to) {
        alert("Please select both locations");
        return;
    }

    fetch("http://localhost:8080/bookingApi/api/location/distance?from=" 
        + encodeURIComponent(from) + "&to=" + encodeURIComponent(to))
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

            const distanceInKm = element.distance.value / 1000;

           
            fetch("http://localhost:8080/bookingApi/fare/get")
                .then(res => res.text())   // ⬅ IMPORTANT (not JSON)
                .then(ratePerKm => {
                    ratePerKm = parseFloat(ratePerKm);

                    const currentFare = (distanceInKm * ratePerKm).toFixed(2);

                    document.getElementById("fare").innerText = currentFare;
                    document.getElementById("fareContainer").style.display = "block";

                    document.getElementById("distance").value = distanceInKm;
                    document.getElementById("price").value = currentFare;
                });
        })
        .catch(error => {
            console.error(error);
            alert("Error calculating distance or fare");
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

	<script>
function openEditModal(id) {
    fetch('http://localhost:8080/bookingApi/getUserById/' + id)
        .then(res => {
            if (!res.ok) throw new Error("User not found");
            return res.json();
        })
        .then(users => {
        	const user = users[0];
            document.getElementById("id").value = user.id;
            document.getElementById("username").value = user.username;
            document.getElementById("password").value = user.password;
            document.getElementById("name").value = user.name;
            document.getElementById("address").value = user.address;
            document.getElementById("email").value = user.email;
            document.getElementById("mobile").value = user.mobile;
            document.getElementById("creationdate").value = user.creationdate;

            document.getElementById("editModal").style.display = "block";
        })
        .catch(err => alert(err.message));
}

function closeModal() {
    document.getElementById("editModal").style.display = "none";
}
</script>




</body>
</html>
