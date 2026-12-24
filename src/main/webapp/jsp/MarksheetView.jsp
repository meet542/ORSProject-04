<!DOCTYPE html>
<%@page import="in.co.rays.proj4.bean.StudentBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<%@page import="in.co.rays.proj4.util.DataUtility"%>
<html>
<head>
<meta charset="UTF-8">
<title>Add Marksheet</title>
</head>
<body>

	<jsp:useBean id="bean" class="in.co.rays.proj4.bean.MarksheetBean"
		scope="request"></jsp:useBean>

	<%
	String succ = ServletUtility.getSuccessMessage(request);
	String error = ServletUtility.getErrorMessage(request);
	List<StudentBean> studentList = (List) request.getAttribute("studentList");
	%>

	<%@ include file="Header.jsp"%>

	<div class="container my-4">
		<div class="row justify-content-center">
			<div class="col-md-8 col-lg-5">
				<div class="card shadow">
					<div class="card-body p-4">

						<h3 class="text-center mb-3"><%=bean.getId() > 0 ? "Update Marksheet" : "Add Marksheet"%></h3>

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

						<form action="<%=ORSView.MARKSHEET_CTL%>" method="post">
							<input type="hidden" name="id"
								value="<%=DataUtility.getStringData(bean.getId())%>">

							<div class="mb-3">
								<label class="form-label"><%=ms.get("marksheet.rollno")%></label>
								<input type="text" name="rollNo" class="form-control"
									placeholder="Enter Roll No."
									value="<%=DataUtility.getStringData(bean.getRollNo())%>">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("rollNo", request)%></div>
							</div>

							<div class="mb-3">
								<label class="form-label"><%=ms.get("marksheet.name")%></label>
								<%=HTMLUtility.getList("studentId", DataUtility.getStringData(bean.getStudentId()), studentList)
		.replace("<select", "<select class='form-select'")%>
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("studentId", request)%></div>
							</div>

							<div class="mb-3">
								<label class="form-label">Physics marks</label> <input
									type="text" name="physics" class="form-control"
									placeholder="Enter physics marks"
									value="<%=DataUtility.getStringData(bean.getPhysics())%>">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("physics", request)%></div>
							</div>

							<div class="mb-3">
								<label class="form-label">Chemistry marks</label> <input
									type="text" name="chemistry" class="form-control"
									placeholder="Enter chemistry marks"
									value="<%=DataUtility.getStringData(bean.getChemistry())%>">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("chemistry", request)%></div>
							</div>

							<div class="mb-3">
								<label class="form-label">Maths marks</label> <input type="text"
									name="maths" class="form-control"
									placeholder="Enter maths marks"
									value="<%=DataUtility.getStringData(bean.getMaths())%>">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("maths", request)%></div>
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