<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome Page</title>
</head>
<body>
	<%@ include file="Header.jsp"%>

	<div class="container my-4">

		<div class="text-center py-4 mb-3">
			<h1>
				Welcome to ORS<%=isLogin ? ", " + user.getFirstName() : ""%></h1>
			<p class="lead mb-0">Manage students, courses and marksheets in
				one place</p>
		</div>

		<%
		if (isLogin) {
			String[][] cards = { { "Student", ORSView.STUDENT_CTL, ORSView.STUDENT_LIST_CTL },
			{ "Faculty", ORSView.FACULTY_CTL, ORSView.FACULTY_LIST_CTL },
			{ "College", ORSView.COLLEGE_CTL, ORSView.COLLEGE_LIST_CTL },
			{ "Course", ORSView.COURSE_CTL, ORSView.COURSE_LIST_CTL },
			{ "Subject", ORSView.SUBJECT_CTL, ORSView.SUBJECT_LIST_CTL },
			{ "Marksheet", ORSView.MARKSHEET_CTL, ORSView.MARKSHEET_LIST_CTL } };
		%>
		<div class="row g-3">
			<%
			for (String[] c : cards) {
			%>
			<div class="col-sm-6 col-lg-4">
				<div class="card shadow text-center h-100">
					<div class="card-body">
						<h5 class="card-title"><%=c[0]%></h5>
						<a href="<%=c[1]%>" class="btn btn-dark btn-sm">Add</a> <a
							href="<%=c[2]%>" class="btn btn-outline-dark btn-sm">View
							List</a>
					</div>
				</div>
			</div>
			<%
			}
			%>
		</div>
		<%
		} else {
		%>
		<div class="text-center">
			<a href="<%=ORSView.LOGIN_CTL%>" class="btn btn-dark btn-lg">Login</a>
			<a href="<%=ORSView.USER_REGISTRATION_CTL%>"
				class="btn btn-outline-dark btn-lg">Sign Up</a>
		</div>
		<%
		}
		%>

	</div>

	<%@include file="Footer.jsp"%>
</body>
</html>