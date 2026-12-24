<!DOCTYPE html>
<%@page import="in.co.rays.proj4.bean.CourseBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="in.co.rays.proj4.util.DataUtility"%>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<html>
<head>
<meta charset="UTF-8">
<title>Add Subject</title>
</head>
<body>

	<jsp:useBean id="bean" class="in.co.rays.proj4.bean.SubjectBean"
		scope="request"></jsp:useBean>

	<%
	String succ = ServletUtility.getSuccessMessage(request);
	String error = ServletUtility.getErrorMessage(request);
	List<CourseBean> courseList = (List) request.getAttribute("courseList");
	%>

	<%@ include file="Header.jsp"%>

	<div class="container my-4">
		<div class="row justify-content-center">
			<div class="col-md-8 col-lg-5">
				<div class="card shadow">
					<div class="card-body p-4">

						<h3 class="text-center mb-3"><%=bean.getId() > 0 ? "Update Subject" : "Add Subject"%></h3>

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

						<form action="<%=ORSView.SUBJECT_CTL%>" method="post">
							<input type="hidden" name="id"
								value="<%=DataUtility.getStringData(bean.getId())%>">

							<div class="mb-3">
								<label class="form-label">Name</label> <input type="text"
									name="name" class="form-control"
									placeholder="Enter Subject Name"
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
								<label class="form-label">Course</label>
								<%=HTMLUtility.getList("courseId", DataUtility.getStringData(bean.getCourseId()), courseList).replace("<select",
		"<select class='form-select'")%>
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("courseId", request)%></div>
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