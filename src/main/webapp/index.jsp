
<%@page import="com.db.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Index Page</title>
<%@include file="component/allcss.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}
</style>
</head>
<body>
	<%@include file="component/navbar.jsp"%>


	<div id="carouselExampleIndicators" class="carousel slide"
		data-bs-ride="carousel">
		<div class="carousel-indicators">
			<button type="button" data-bs-target="#carouselExampleIndicators"
				data-bs-slide-to="0" class="active" aria-current="true"
				aria-label="Slide 1"></button>
			<button type="button" data-bs-target="#carouselExampleIndicators"
				data-bs-slide-to="1" aria-label="Slide 2"></button>
			<button type="button" data-bs-target="#carouselExampleIndicators"
				data-bs-slide-to="2" aria-label="Slide 3"></button>
		</div>
		<div class="carousel-inner">
			<div class="carousel-item active">
				<img src="img/hos2.jpg" class="d-block w-100" alt="..."
					height="560px">
			</div>
			<div class="carousel-item">
				<img src="img/hos3.jpg" class="d-block w-100" alt="..."
					height="560px">
			</div>
			<div class="carousel-item">
				<img src="img/hos1.jpg" class="d-block w-100" alt="..."
					height="560px">
			</div>
		</div>
		<button class="carousel-control-prev" type="button"
			data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
			<span class="carousel-control-prev-icon" aria-hidden="true"></span> <span
				class="visually-hidden">Previous</span>
		</button>
		<button class="carousel-control-next" type="button"
			data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
			<span class="carousel-control-next-icon" aria-hidden="true"></span> <span
				class="visually-hidden">Next</span>
		</button>
	</div>

	<div class="container p-3">
		<p class="text-center fs-2 ">Key Features of our Hospital</p>

		<div class="row">
			<div class="col-md-8 p-5">
				<div class="row">
					<div class="col-md-6">
						<div class="card paint-card">
							<div class="card-body">
								<p class="fs-5">Location & Parking</p>
								<p>Consider whether the hospital location is safe and
									convenient for you, your family, friends, and advocate. Is the
									hospital accessible by public transportation? Does the hospital
									have convenient and inexpensive parking?</p>
							</div>
						</div>
					</div>

					<div class="col-md-6">
						<div class="card paint-card">
							<div class="card-body">
								<p class="fs-5">Patient Rooms, Privacy, & Visitors</p>
								<p>Find out whether you will share a room and how your
									privacy will be maintained. Ask about the hospital policy on
									visitors to find out the hours, if there is a limit on how many
									visitors you may have at one time or in one day</p>
							</div>
						</div>
					</div>

					<div class="col-md-6 mt-2">
						<div class="card paint-card">
							<div class="card-body">
								<p class="fs-5">Discharge Planning</p>
								<p>A discharge planner helps patients prepare for leaving
									the hospital. This person makes sure you have all the
									information you need — in writing — about your medications,
									dietary restrictions, activity restrictions, follow-up
									appointments, and any therapy.</p>
							</div>
						</div>
					</div>

					<div class="col-md-6 mt-2">
						<div class="card paint-card">
							<div class="card-body">
								<p class="fs-5">Language Assistance</p>
								<p>By California law, all general acute care hospitals must
									provide language assistance services 24 hours per day in
									languages spoken by large segments of the community.Hospitals
									keep a list of qualified interpreters, and information should
									be posted about how to get help.</p>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<img alt="" src="img/doct2.jpg">
			</div>

		</div>
	</div>
	<hr>
	<div class="container p-2">
		<p class="text-center fs-2 ">Doctor's Team</p>
		<div class="row">


			<div class="col-md-3">
				<div class="card paint-card">
					<div class="card-body text-center">
						<img src="img/doct1.jpg" width="250px" height="300px">
						<p class="fw-bold fs-5">Dr. Shiong</p>
						<p class="fs-7">(CEO & Chairman)</p>
					</div>
				</div>
			</div>


			<div class="col-md-3">
				<div class="card paint-card">
					<div class="card-body text-center">
						<img src="img/doct3.jpg" width="250px" height="300px">
						<p class="fw-bold fs-5">Dr. Siva Kumar</p>
						<p class="fs-7">(Cheif Doctor)</p>
					</div>
				</div>
			</div>


			<div class="col-md-3">
				<div class="card paint-card">
					<div class="card-body text-center">
						<img src="img/doct4.jpg" width="250px" height="300px">
						<p class="fw-bold fs-5">Dr. Sandeep Vaishya</p>
						<p class="fs-7">(Cheif Doctor)</p>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card paint-card">
					<div class="card-body text-center">
						<img src="img/doct5.jpg" width="250px" height="300px">
						<p class="fw-bold fs-5">Dr. Randhir Sud</p>
						<p class="fs-7">(Cheif Doctor)</p>
					</div>
				</div>
			</div>

		</div>
	</div>


	<%@include file="component/footer.jsp"%>>

</body>
</html>