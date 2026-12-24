<!DOCTYPE html>
<%@page import="in.co.rays.proj4.controller.RoleCtl"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="in.co.rays.proj4.bean.RoleBean"%>
<%@page import="in.co.rays.proj4.util.DataUtility"%>
<%@page import="in.co.rays.proj4.controller.LoginCtl"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<html>
<head>
<meta charset="UTF-8">
<title>Add Role</title>
</head>
<body>

	<jsp:useBean id="bean" class="in.co.rays.proj4.bean.RoleBean"
		scope="request"></jsp:useBean>

	<%
	String succ = ServletUtility.getSuccessMessage(request);
	String error = ServletUtility.getErrorMessage(request);
	%>

	<%@ include file="Header.jsp"%>

	<div class="container my-4">
		<div class="row justify-content-center">
			<div class="col-md-8 col-lg-5">
				<div class="card shadow">
					<div class="card-body p-4">

						<h3 class="text-center mb-3"><%=bean != null && bean.getId() > 0 ? "Update Role" : "Add Role"%></h3>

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

						<form action="<%=ORSView.ROLE_CTL%>" method="post">
							<input type="hidden" name="id"
								value="<%=DataUtility.getStringData(bean.getId())%>">

							<div class="mb-3">
								<label class="form-label">Name</label> <input type="text"
									name="name" class="form-control" placeholder="Enter role name"
									value="<%=DataUtility.getStringData(bean.getName())%>">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("name", request)%></div>
							</div>

							<div class="mb-3">
								<label class="form-label">Description</label> <input type="text"
									name="description" class="form-control"
									placeholder="Enter role description"
									value="<%=DataUtility.getStringData(bean.getDescription())%>">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("description", request)%></div>
							</div>

							<div class="d-grid">
								<input type="submit" name="operation" class="btn btn-dark"
									value="<%=bean != null && bean.getId() > 0 ? BaseCtl.OP_UPDATE : BaseCtl.OP_SAVE%>">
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