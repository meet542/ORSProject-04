<%@page import="in.co.rays.proj4.util.MessageSource"%>
<%@page import="in.co.rays.proj4.controller.ORSView"%>
<%@page import="in.co.rays.proj4.bean.UserBean"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>ORS Project</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
.form-control:focus, .form-select:focus, .form-check-input:focus {
	border-color: #212529;
	box-shadow: 0 0 0 0.25rem rgba(33, 37, 41, 0.25);
}
</style>
</head>

<body>
	<%
	MessageSource ms = MessageSource.getInstance();
	UserBean user = (UserBean) session.getAttribute("user");
	String role = (String) session.getAttribute("role");
	boolean isLogin = user != null;
	String welcomeMsg = "Hii, ";
	String locale = ms.getLanguage();
	%>

	<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-3">
		<div class="container-fluid">
			<span class="navbar-brand">ORS Project</span>

			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#menu">
				<span class="navbar-toggler-icon"></span>
			</button>

			<div class="collapse navbar-collapse" id="menu">
				<ul class="navbar-nav me-auto">
					<%
					if (isLogin) {
					%>

					<li class="nav-item"><a class="nav-link"
						href="<%=ORSView.WELCOME_CTL%>">Welcome</a></li>

					<li class="nav-item dropdown"><a
						class="nav-link dropdown-toggle" href="#"
						data-bs-toggle="dropdown">Role</a>
						<ul class="dropdown-menu">
							<li><a class="dropdown-item" href="<%=ORSView.ROLE_CTL%>">Add
									Role</a></li>
							<li><a class="dropdown-item"
								href="<%=ORSView.ROLE_LIST_CTL%>">Role List</a></li>
						</ul></li>

					<li class="nav-item dropdown"><a
						class="nav-link dropdown-toggle" href="#"
						data-bs-toggle="dropdown">User</a>
						<ul class="dropdown-menu">
							<li><a class="dropdown-item" href="<%=ORSView.USER_CTL%>">Add
									User</a></li>
							<li><a class="dropdown-item"
								href="<%=ORSView.USER_LIST_CTL%>">User List</a></li>
						</ul></li>

					<li class="nav-item dropdown"><a
						class="nav-link dropdown-toggle" href="#"
						data-bs-toggle="dropdown">College</a>
						<ul class="dropdown-menu">
							<li><a class="dropdown-item" href="<%=ORSView.COLLEGE_CTL%>">Add
									College</a></li>
							<li><a class="dropdown-item"
								href="<%=ORSView.COLLEGE_LIST_CTL%>">College List</a></li>
						</ul></li>

					<li class="nav-item dropdown"><a
						class="nav-link dropdown-toggle" href="#"
						data-bs-toggle="dropdown">Faculty</a>
						<ul class="dropdown-menu">
							<li><a class="dropdown-item" href="<%=ORSView.FACULTY_CTL%>">Add
									Faculty</a></li>
							<li><a class="dropdown-item"
								href="<%=ORSView.FACULTY_LIST_CTL%>">Faculty List</a></li>
						</ul></li>

					<li class="nav-item dropdown"><a
						class="nav-link dropdown-toggle" href="#"
						data-bs-toggle="dropdown">Course</a>
						<ul class="dropdown-menu">
							<li><a class="dropdown-item" href="<%=ORSView.COURSE_CTL%>">Add
									Course</a></li>
							<li><a class="dropdown-item"
								href="<%=ORSView.COURSE_LIST_CTL%>">Course List</a></li>
						</ul></li>

					<li class="nav-item dropdown"><a
						class="nav-link dropdown-toggle" href="#"
						data-bs-toggle="dropdown">Student</a>
						<ul class="dropdown-menu">
							<li><a class="dropdown-item" href="<%=ORSView.STUDENT_CTL%>">Add
									Student</a></li>
							<li><a class="dropdown-item"
								href="<%=ORSView.STUDENT_LIST_CTL%>">Student List</a></li>
						</ul></li>

					<li class="nav-item dropdown"><a
						class="nav-link dropdown-toggle" href="#"
						data-bs-toggle="dropdown">Subject</a>
						<ul class="dropdown-menu">
							<li><a class="dropdown-item" href="<%=ORSView.SUBJECT_CTL%>">Add
									Subject</a></li>
							<li><a class="dropdown-item"
								href="<%=ORSView.SUBJECT_LIST_CTL%>">Subject List</a></li>
						</ul></li>

					<li class="nav-item dropdown"><a
						class="nav-link dropdown-toggle" href="#"
						data-bs-toggle="dropdown">Marksheet</a>
						<ul class="dropdown-menu">
							<li><a class="dropdown-item"
								href="<%=ORSView.MARKSHEET_CTL%>">Add Marksheet</a></li>
							<li><a class="dropdown-item"
								href="<%=ORSView.MARKSHEET_LIST_CTL%>">Marksheet List</a></li>
						</ul></li>

					<li class="nav-item dropdown"><a
						class="nav-link dropdown-toggle" href="#"
						data-bs-toggle="dropdown">Profile</a>
						<ul class="dropdown-menu">
							<li><a class="dropdown-item"
								href="<%=ORSView.FORGET_PASSWORD_CTL%>">Forget Password</a></li>
							<li><a class="dropdown-item"
								href="<%=ORSView.CHANGE_PASSWORD_CTL%>">Change Password</a></li>
							<li><a class="dropdown-item"
								href="<%=ORSView.LOGIN_CTL + "?operation=logout"%>">Logout</a></li>
						</ul></li>

					<%
					} else {
					%>

					<li class="nav-item"><a class="nav-link"
						href="<%=ORSView.WELCOME_CTL%>">Welcome</a></li>
					<li class="nav-item"><a class="nav-link"
						href="<%=ORSView.LOGIN_CTL%>">Login</a></li>
					<li class="nav-item"><a class="nav-link"
						href="<%=ORSView.USER_REGISTRATION_CTL%>">SignUp</a></li>

					<%
					}
					%>
				</ul>

				<span class="navbar-text me-3"> <%=isLogin ? welcomeMsg + user.getFirstName() + " (" + role + ")" : "Hi, Guest"%>
				</span>

				<form class="m-0">
					<select name="lang" class="form-select form-select-sm w-auto"
						onchange="this.form.submit()">
						<option value="en" <%=("en".equals(locale)) ? "selected" : ""%>>English</option>
						<option value="hi" <%=("hi".equals(locale)) ? "selected" : ""%>>Hindi</option>
					</select>
				</form>
			</div>
		</div>
	</nav>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>