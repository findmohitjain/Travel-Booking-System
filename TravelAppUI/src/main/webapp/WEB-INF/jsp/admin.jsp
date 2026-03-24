
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page isELIgnored="true"%>
<%@ page import="com.simplilearn.travel.entity.User"%>

<%@ page import="java.util.List"%>
<%@ page import="com.simplilearn.travel.entity.Booking"%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
User user = (User) session.getAttribute("user");

if (user == null || !"admin".equalsIgnoreCase(user.getUsertype())) {
	response.sendRedirect(request.getContextPath() + "http://localhost:8080/booking/login");
	return;
}
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
body {
	margin: 0;
	font-family: Arial;
	background: #f4f6f9;
}

/* HEADER */
.header {
	background: #2c3e50;
	color: white;
	padding: 15px 30px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.header a {
	color: white;
	text-decoration: none;
	background: red;
	padding: 8px 15px;
	border-radius: 4px;
}

/* LAYOUT */
.main {
	display: flex;
	padding: 20px;
}

.sidebar {
	width: 250px;
	background: #34495e;
	color: white;
	padding: 20px;
	border-radius: 8px;
}

.sidebar h3 {
	margin-top: 0;
}

.sidebar button {
	width: 100%;
	padding: 10px;
	margin-top: 10px;
	border: none;
	background: #17a2b8;
	color: white;
	cursor: pointer;
	border-radius: 4px;
}

.table-container {
    max-height: 300px;      /* adjust height as needed */
    overflow-y: auto;
    border: 1px solid #ccc;
}

table {
    border-collapse: collapse;
}

thead th {
    position: sticky;
    top: 0;
    background-color: #343a40;
    color: white;
    z-index: 1;
}


/* CONTENT */
.content {
	flex: 1;
	margin-left: 20px;
	background: white;
	padding: 20px;
	border-radius: 8px;
}

/* TABLE */
table {
	width: 100%;
	border-collapse: collapse;
}

th, td {
	padding: 10px;
	border-bottom: 1px solid #ddd;
}

th {
	background: #f0f0f0;
}

/* BUTTONS */
.action-btn {
	padding: 6px 10px;
	border: none;
	cursor: pointer;
	border-radius: 4px;
}

.view {
	background: #007bff;
	color: white;
}

.edit {
	background: #28a745;
	color: white;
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
	width: 800px;
	margin: 100px auto;
	padding: 40px;
	border-radius: 8px;
}

.close {
	float: right;
	cursor: pointer;
	font-weight: bold;
}
</style>
</head>

<body>

	<!-- HEADER -->
	<div class="header">
		<div>
			<b>Admin:</b>
			<%=user.getName()%></div>
		<a href="logout">Logout</a>
	</div>

	<!-- MAIN -->
	<div class="main">
		<div class="sidebar">
			<h3>Admin Actions</h3>

			<!-- VIEW FARE -->
			<form action="/booking/getFare" method="get">
				<button type="submit">View Fare</button>
			</form>

			<!-- SET FARE -->
			<form action="/booking/setFare" method="post">
				<input type="number" step="0.01" name="pricePerKm"
					placeholder="Fare per KM" style="width:91% !important" required>
				<button type="submit">Update Fare</button>
			</form>


			<!-- Add User -->

			<button type="submit" onclick="openSaveModel()">Add Users</button>

		</div>


		<!-- CONTENT -->
		<div class="content">
			<h3>User List</h3>


			<table border="1" width="100%" cellpadding="8">
				<tr style="background: #343a40; color: white;">
					<th>ID</th>
					<th>User Type</th>
					<th>Name</th>
					<th>User Name</th>
					<th>Password</th>
					<th>Email</th>
					<th>Mobile</th>
					<th>Address</th>
					<th>Action</th>
				</tr>

				<%
				List<User> users = (List<User>) request.getAttribute("users");
				if (users != null) {
					for (User u : users) {
				%>
				<tr>
					<td><%=u.getId()%></td>
					<td><%=u.getUsertype()%></td>
					<td><%=u.getName()%></td>
					<td><%=u.getUsername()%></td>

					<td><%=u.getPassword()%></td>
					<td><%=u.getEmail()%></td>
					<td><%=u.getMobile()%></td>
					<td><%=u.getAddress()%></td>
					<td><i class="fa-solid fa-eye action-icon"
						style="cursor: pointer;" title="View Bookings"
						onclick="viewBookings('<%=u.getId()%>')"></i> <i
						class="fa-solid fa-pen-to-square action-icon edit"
						style="cursor: pointer;" title="Edit User"
						onclick="openEditModal(<%=u.getId()%>)"></i> <i
						class="fa-solid fa-trash action-icon delete" title="Delete User"
						style="cursor: pointer;" onclick="deleteUser('<%=u.getId()%>')"></i></td>
				</tr>
				<%
				}
				}
				%>

			</table>

		</div>
	</div>


	<!-- BOOKING MODAL -->
<div class="modal" id="bookingModal">
    <div class="modal-content">
        <span class="close" onclick="closeModalBooking()">×</span>
        <h3>Booking Details</h3>

        <div class="table-container">
            <table border="1" width="100%" cellpadding="5">
                <thead>
                    <tr>
                        <th>Booking ID</th>
                        <th>Date</th>
                        <th>Source</th>
                        <th>Destination</th>
                        <th>Price (₹)</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="bookingBody"></tbody>
            </table>
        </div>

    </div>
</div>



	<!-- EDIT MODAL -->
	<div class="modal" id="editModal" style="display: none;">
		<div class="modal-content">
			<span class="close" onclick="closeModal()">×</span>
			<h3>Edit User</h3>

			<form action="updateUser" method="post">

				<!-- hidden ID -->
				<input type="hidden" id="id" name="id"> <input type="text"
					id="username" name="username" placeholder="Username"> 
				<input type="password" id="password" name="password" placeholder="Password">
				<input type="text" id="name" name="name" placeholder="Name">
					
				<input type="text" id="address" name="address" placeholder="Address"> 
			    <input type="text" id="usertype" name="usertype" placeholder="User Type">
			    <input type="text" id="email" name="email" placeholder="Email">
			    <input type="text" id="mobile" name="mobile" placeholder="Mobile">

				<input type="date" id="creationdate" name="creationdate">

				<button type="submit">Update</button>
			</form>

		</div>
	</div>

	<!-- Add User Model -->

	<div class="modal" id="saveModal" style="display: none;">
		<div class="modal-content">
			<span class="close" onclick="closeModalSave()">×</span>
			<h3>Add User</h3>

			<form action="/booking/registerAdmin" method="post">

				<!-- hidden ID -->
				<input type="text" name="username" placeholder="Username"> 
				<input type="password" name="password" placeholder="Password">
					 
		        <input type="text" name="name" placeholder="Name">
		        <input type="text" name="email" placeholder="Email">
		        <input type="text" name="mobile" placeholder="Mobile"> 
					
					<input type="text" name="address" placeholder="Address">
										
					<select type="text" name="usertype" placeholder="User Type">
					
					<option>Select</option>
					<option value="ADMIN">Admin</option>
					<option value="USER">User</option>

				</select> <input type="date" name="creationdate">

				<button type="submit">Save</button>
			</form>

		</div>
	</div>

	<!-- Add User Model -->

	<div class="modal" id="fareModal" style="display: none;">
		<div class="modal-content">
			<span class="close" onclick="closeModal()">×</span>
			<h3>View Fare</h3>



		</div>
	</div>

	<script>
	function openSaveModel() {
		document.getElementById("saveModal").style.display = "block";
	}
	
		function closeModal(id) {
			document.getElementById(id).style.display = "none";
		}
		function openFareModel() {
			document.getElementById("fareModal").style.display = "block";
		}
	</script>

	<script>
	function viewBookings(userId) {
	    fetch('http://localhost:8080/bookingApi/getBookingsByUserId/' + userId)
	        .then(response => response.json())
	        .then(data => {

	            let tbody = document.getElementById('bookingBody');
	            tbody.innerHTML = '';

	            if (data.length === 0) {
	                tbody.innerHTML =
	                    '<tr><td colspan="7">No bookings found</td></tr>';
	            } else {
	                data.forEach(b => {

	                    let actionBtn = '';

	                    // ADMIN actions only when booking is BOOKED
	                    if (b.status === 'BOOKED') {
	                        actionBtn = `
	                            <button onclick="confirmRide(${b.bookingId})"
	                                style="background:green;color:white;
	                                border:none;padding:5px 8px;
	                                border-radius:4px;cursor:pointer;">
	                                ✔
	                            </button>

	                            <button onclick="cancelRide(${b.bookingId})"
	                                style="background:red;color:white;
	                                border:none;padding:5px 8px;
	                                border-radius:4px;cursor:pointer;margin-left:5px;">
	                                ✖
	                            </button>
	                        `;
	                    } else if (b.status === 'CONFIRMED') {
	                        actionBtn = `
	                            <button onclick="cancelRide(${b.bookingId})"
	                                style="background:red;color:white;
	                                border:none;padding:5px 8px;
	                                border-radius:4px;cursor:pointer;">
	                                ✖
	                            </button>
	                                <button onclick="completeRide(${b.bookingId})"
		                                style="background:green;color:white;
		                                border:none;padding:5px 8px;
		                                border-radius:4px;cursor:pointer;">
		                                Complete
		                            </button>    
	                        `;
	                    } else {
	                        actionBtn = '-';
	                    }

	                    tbody.innerHTML += `
	                        <tr>
	                            <td>${b.bookingId}</td>
	                            <td>${b.bookingdate}</td>
	                            <td>${b.source}</td>
	                            <td>${b.destination}</td>
	                            <td>₹${b.price}</td>
	                            <td>${b.status}</td>
	                            <td>${actionBtn}</td>
	                        </tr>
	                    `;
	                });
	            }

	            document.getElementById('bookingModal').style.display = 'block';
	        })
	        .catch(err => console.error(err));
	}

function closeModal() {
    document.getElementById(id).style.display = 'none';
}
</script>



	<script>
		function openBooking() {
			document.getElementById("bookingModal").style.display = "block";
		}
		function openEdit() {
			document.getElementById("editModal").style.display = "block";
		}
		function closeModal(id) {
			document.getElementById(id).style.display = "none";
		}
	</script>
	<script>

function deleteUser(id) {

    if (!confirm("Are you sure you want to delete this user?")) return;

    fetch('http://localhost:8080/bookingApi/deleteUsers/' + id, {
        method: 'DELETE'
    })
    .then(res => {
        if (!res.ok) throw new Error("Delete failed");
        alert("User deleted successfully");
        location.reload();
    })
    .catch(err => alert(err.message));
}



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
            document.getElementById("email").value = user.email;
            document.getElementById("mobile").value = user.mobile;
            document.getElementById("address").value = user.address;
            document.getElementById("usertype").value = user.usertype;
            document.getElementById("creationdate").value = user.creationdate;

            document.getElementById("editModal").style.display = "block";
        })
        .catch(err => alert(err.message));
}

function confirmRide(bookingId) {
    if (!confirm("Confirm this ride?")) return;

    fetch('http://localhost:8080/bookingApi/updateBooking/' + bookingId, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ status: 'CONFIRMED' })
    })
    .then(res => {
        if (res.ok) {
            alert("Ride Confirmed");
            location.reload();
        } else {
            alert("Action Failed");
        }
    });
}

function cancelRide(bookingId) {
    if (!confirm("Cancel this ride?")) return;

    fetch('http://localhost:8080/bookingApi/updateBooking/' + bookingId, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ status: 'CANCELLED' })
    })
    .then(res => {
        if (res.ok) {
            alert("Ride Cancelled");
            location.reload();
        } else {
            alert("Action Failed");
        }
    });
}



function completeRide(bookingId) {
    if (!confirm("Complete this ride?")) return;

    fetch('http://localhost:8080/bookingApi/updateBooking/' + bookingId, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ status: 'COMPLETED' })
    })
    .then(res => {
        if (res.ok) {
            alert("Ride Complete");
            location.reload();
        } else {
            alert("Action Failed");
        }
    });
}

function closeModal() {
    document.getElementById("editModal").style.display = "none";
}

function closeModalSave() {
    document.getElementById("saveModal").style.display = "none";
}
function closeModalBooking() {
    document.getElementById("bookingModal").style.display = "none";
}
</script>



</body>
</html>
