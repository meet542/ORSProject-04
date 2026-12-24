<!DOCTYPE html>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password</title>
</head>
<body>

	<%
	String succ = ServletUtility.getSuccessMessage(request);
	String error = ServletUtility.getErrorMessage(request);
	%>

	<%@ include file="Header.jsp"%>

	<div class="container my-4">
		<div class="row justify-content-center">
			<div class="col-md-6 col-lg-4">
				<div class="card shadow">
					<div class="card-body p-4">

						<h3 class="text-center mb-3">Change Password</h3>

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

						<form action="<%=ORSView.CHANGE_PASSWORD_CTL%>" method="post">

							<div class="mb-3">
								<label class="form-label">Login</label> <input type="text"
									name="login" class="form-control" placeholder="Enter login id"
									value="">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("login", request)%></div>
							</div>

							<div class="mb-3">
								<label class="form-label">Old Password</label> <input
									type="password" name="oldPassword" class="form-control"
									placeholder="Enter old password" value="">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("oldPassword", request)%></div>
							</div>

							<div class="mb-3">
								<label class="form-label">New Password</label> <input
									type="password" name="newPassword" class="form-control"
									placeholder="Enter new password" value="">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("newPassword", request)%></div>
							</div>

							<div class="d-grid">
								<input type="submit" name="operation" class="btn btn-dark"
									value="Go">
							</div>

						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

	<%@include file="Footer.jsp"%>
</body>
</html>