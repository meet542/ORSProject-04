<!DOCTYPE html>
<%@page import="java.util.HashMap"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<%@page import="in.co.rays.proj4.util.DataUtility"%>
<%@page import="in.co.rays.proj4.bean.CollegeBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<html>
<head>
<meta charset="UTF-8">
<title>Add Faculty</title>
</head>
<body>

	<jsp:useBean id="bean" class="in.co.rays.proj4.bean.FacultyBean"
		scope="request"></jsp:useBean>

	<%
	String succ = ServletUtility.getSuccessMessage(request);
	String error = ServletUtility.getErrorMessage(request);
	List<CollegeBean> collegeList = (List) request.getAttribute("collegeList");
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

						<h3 class="text-center mb-3"><%=bean.getId() > 0 ? "Update Faculty" : "Add Faculty"%></h3>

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

						<form action="<%=ORSView.FACULTY_CTL%>" method="post">
							<input type="hidden" name="id"
								value="<%=DataUtility.getStringData(bean.getId())%>">

							<div class="row g-3">

								<div class="col-12">
									<label class="form-label">College</label>
									<%=HTMLUtility.getList("clgId", DataUtility.getStringData(bean.getCollegeId()), collegeList).replace("<select",
		"<select class='form-select'")%>
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("clgId", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">First Name</label> <input type="text"
										name="firstName" class="form-control"
										placeholder="Enter faculty's first name"
										value="<%=DataUtility.getStringData(bean.getFirstName())%>">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("firstName", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Last Name</label> <input type="text"
										name="lastName" class="form-control"
										placeholder="Enter faculty's last name"
										value="<%=DataUtility.getStringData(bean.getLastName())%>">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("lastName", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Email</label> <input type="text"
										name="email" class="form-control"
										placeholder="Enter faculty's email"
										value="<%=DataUtility.getStringData(bean.getEmail())%>">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("email", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Mobile No.</label> <input type="text"
										name="mobileNo" class="form-control"
										placeholder="Enter faculty's mobile no."
										value="<%=DataUtility.getStringData(bean.getMobileNo())%>">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("mobileNo", request)%></div>
								</div>

								<div class="col-12">
									<label class="form-label">Address</label> <input type="text"
										name="address" class="form-control"
										placeholder="Enter faculty's address"
										value="<%=DataUtility.getStringData(bean.getAddress())%>">
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("address", request)%></div>
								</div>

								<div class="col-md-6">
									<label class="form-label">Gender</label>
									<%=HTMLUtility.getList("gender", DataUtility.getStringData(bean.getGender()), map).replace("<select",
		"<select class='form-select'")%>
									<div class="text-danger small"><%=ServletUtility.getErrorMessage("gender", request)%></div>
								</div>

								<div class="col-md-6">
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