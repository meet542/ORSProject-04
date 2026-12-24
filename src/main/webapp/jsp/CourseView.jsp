<!DOCTYPE html>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="in.co.rays.proj4.util.DataUtility"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<html>
<head>
<meta charset="UTF-8">
<title>Add Course</title>
</head>
<body>

	<jsp:useBean id="bean" class="in.co.rays.proj4.bean.CourseBean"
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

						<h3 class="text-center mb-3"><%=bean.getId() > 0 ? "Update Course" : "Add Course"%></h3>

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

						<form action="<%=ORSView.COURSE_CTL%>" method="post">
							<input type="hidden" name="id"
								value="<%=DataUtility.getStringData(bean.getId())%>">

							<div class="mb-3">
								<label class="form-label">Name</label> <input type="text"
									name="name" class="form-control"
									placeholder="Enter Course Name"
									value="<%=DataUtility.getStringData(bean.getName())%>">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("name", request)%></div>
							</div>

							<div class="mb-3">
								<label class="form-label">Description</label> <input type="text"
									name="description" class="form-control"
									placeholder="Enter description"
									value="<%=DataUtility.getStringData(bean.getDescription())%>">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("description", request)%></div>
							</div>

							<div class="mb-3">
								<label class="form-label">Duration</label> <input type="text"
									name="duration" class="form-control"
									placeholder="Enter duration"
									value="<%=DataUtility.getStringData(bean.getDuration())%>">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("duration", request)%></div>
							</div>

							<div class="d-grid">
								<input type="submit" name="operation" class="btn btn-dark"
									value="<%=bean.getId() > 0 ? BaseCtl.OP_UPDATE : BaseCtl.OP_SAVE%>">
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