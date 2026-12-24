<!DOCTYPE html>
<%@page import="java.util.HashMap"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="in.co.rays.proj4.util.DataUtility"%>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<%@page import="in.co.rays.proj4.bean.RoleBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<html>
<head>
<meta charset="UTF-8">
<title>Add User</title>
</head>
<body>

	<jsp:useBean id="bean" class="in.co.rays.proj4.bean.UserBean"
		scope="request"></jsp:useBean>

	<%
	String succ = ServletUtility.getSuccessMessage(request);
	String error = ServletUtility.getErrorMessage(request);
	List<RoleBean> roleList = (List) request.getAttribute("roleList");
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

						<h3 class="text-center mb-3"><%=bean.getId() > 0 ? "Update User" : "Add User"%></h3>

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

						<%
						if (bean.getId() > 0) {
						%>
						<form action="<%=ORSView.UPLOAD_PHOTO_CTL%>" method="post"
							enctype="multipart/form-data" class="text-center mb-4">
							<input type="hidden" name="id" value="<%=bean.getId()%>">
							<img src="<%=ORSView.UPLOAD_PHOTO_CTL%>?id=<%=bean.getId()%>"
								width="80" height="80" class="rounded-circle border mb-2"
								alt="Photo">
							<div class="input-group">
								<input type="file" name="photo" class="form-control"> <input
									type="submit" value="Upload Photo" class="btn btn-outline-dark">
							</div>
						</form>
						<%
						}
						%>

						<form action="<%=ORSView.USER_CTL%>" method="post">
							<input type="hidden" name="id"
								value="<%=DataUtility.getStringData(bean.getId())%>">

							<div class="row g-3">

								<div class="col-md-6">
									<label class="form-label">First Name</label> <input type="text"
										name="firstName" class="form-control"
										placeholder="Enter first name"
										value="<%=DataUtility.getStringData(bean.getFirstName())%>">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("firstName", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Last Name</label> <input type="text"
										name="lastName" class="form-control"
										placeholder="Enter last name"
										value="<%=DataUtility.getStringData(bean.getLastName())%>">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("lastName", request)%></div>
								</div>

								<div class="col-12">
									<label class="form-label">Login</label> <input type="text"
										name="login" class="form-control" placeholder="Enter login"
										value="<%=DataUtility.getStringData(bean.getLogin())%>">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("login", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Password</label> <input
										type="password" name="password" class="form-control"
										placeholder="Enter password"
										value="<%=DataUtility.getStringData(bean.getPassword())%>">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("password", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Confirm Password</label> <input
										type="password" name="confirmPassword" class="form-control"
										placeholder="Enter confirm password"
										value="<%=DataUtility.getStringData(bean.getPassword())%>">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("confirmPassword", request)%></div>
								</div>

								<div class="col-md-4">
									<label class="form-label">Gender</label>
									<%=HTMLUtility.getList("gender", DataUtility.getStringData(bean.getGender()), map).replace("<select",
		"<select class='form-select'")%>
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("gender", request)%></div>
								</div>

								<div class="col-md-4">
									<label class="form-label">Role</label>
									<%=HTMLUtility.getList("roleId", DataUtility.getStringData(bean.getRoleId()), roleList).replace("<select",
		"<select class='form-select'")%>
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("roleId", request)%></div>
								</div>

								<div class="col-md-4">
									<label class="form-label">D.O.B</label> <input type="date"
										name="dob" class="form-control"
										value="<%=DataUtility.getStringData(bean.getDob())%>">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("dob", request)%></div>
								</div>

								<div class="col-12 d-grid">
									<input type="submit" name="operation" class="btn btn-dark"
										value="<%=bean.getId() > 0 ? BaseCtl.OP_UPDATE : BaseCtl.OP_SAVE%>">
								</div>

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