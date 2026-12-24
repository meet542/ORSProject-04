<!DOCTYPE html>
<%@page import="java.util.HashMap"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<%@page import="in.co.rays.proj4.controller.UserRegistrationCtl"%>
<%@page import="in.co.rays.proj4.util.DataUtility"%>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration Page</title>
</head>
<body>

	<jsp:useBean id="bean" class="in.co.rays.proj4.bean.UserBean"
		scope="request"></jsp:useBean>

	<%
	String succ = ServletUtility.getSuccessMessage(request);
	String error = ServletUtility.getErrorMessage(request);
	HashMap<String, String> map = new HashMap<String, String>();
	map.put("Male", "Male");
	map.put("Female", "Female");
	%>

	<%@ include file="Header.jsp"%>

	<div class="container my-4">
		<div class="row justify-content-center">
			<div class="col-md-10 col-lg-7">
				<div class="card shadow">
					<div class="card-body p-4">

						<h3 class="text-center mb-3">Registration</h3>

						<%
						if (!succ.isEmpty()) {
						%>
						<div class="alert alert-success alert-dismissible fade show">
							<button type="button" class="btn-close" data-bs-dismiss="alert"></button><%=succ%></div>
						<%
						}
						%>
						<%
						if (!error.isEmpty()) {
						%>
						<div class="alert alert-danger alert-dismissible fade show">
							<button type="button" class="btn-close" data-bs-dismiss="alert"></button><%=error%></div>
						<%
						}
						%>

						<form action="<%=ORSView.USER_REGISTRATION_CTL%>" method="post">
							<div class="row g-3">

								<div class="col-md-6">
									<label class="form-label">First Name <span
										class="text-danger">*</span></label> <input type="text"
										name="firstName" class="form-control"
										placeholder="Enter first name">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("firstName", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Last Name <span
										class="text-danger">*</span></label> <input type="text"
										name="lastName" class="form-control"
										placeholder="Enter last name">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("lastName", request)%></div>
								</div>

								<div class="col-12">
									<label class="form-label">Login <span
										class="text-danger">*</span></label> <input type="text" name="login"
										class="form-control" placeholder="Enter login ID">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("login", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Password <span
										class="text-danger">*</span></label> <input type="password"
										name="password" class="form-control"
										placeholder="Enter password">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("password", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Confirm Password <span
										class="text-danger">*</span></label> <input type="password"
										name="confirmPassword" class="form-control"
										placeholder="Re-enter password">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("confirmPassword", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Gender</label>
									<%=HTMLUtility.getList("gender", DataUtility.getStringData(bean.getGender()), map).replace("<select",
		"<select class='form-select'")%>
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("gender", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">DOB <span class="text-danger">*</span></label>
									<input type="date" name="dob" class="form-control">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("dob", request)%></div>
								</div>

								<div class="col-12 d-grid">
									<input type="submit" name="operation" class="btn btn-dark"
										value="<%=UserRegistrationCtl.OP_SIGN_UP%>">
								</div>

							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

	<%@ include file="Footer.jsp"%>
</body>
</html>