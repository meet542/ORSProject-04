<%@page import="in.co.rays.proj4.bean.CollegeBean"%>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="in.co.rays.proj4.bean.FacultyBean"%>
<%@page import="java.util.Iterator"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Faculty List</title>
</head>
<body>
	<%
	List<CollegeBean> collegeList = (List) request.getAttribute("collegeList");
	String succMsg = ServletUtility.getSuccessMessage(request);
	String errMsg = ServletUtility.getErrorMessage(request);
	List<FacultyBean> list = ServletUtility.getList(request);
	List<FacultyBean> nextList = (List<FacultyBean>) request.getAttribute("nextList");
	int pageNo = ServletUtility.getPageNo(request);
	int pageSize = ServletUtility.getPageSize(request);
	int index = (pageNo - 1) * pageSize + 1;
	Iterator<FacultyBean> it = list.iterator();
	%>

	<%@include file="Header.jsp"%>

	<div class="container-fluid my-4">

		<h3 class="text-center mb-3">Faculty List</h3>

		<%
		if (!succMsg.isEmpty()) {
		%>
		<div class="alert alert-success alert-dismissible fade show">
			<button type="button" class="btn-close" data-bs-dismiss="alert"></button><%=succMsg%></div>
		<%
		}
		%>
		<%
		if (!errMsg.isEmpty()) {
		%>
		<div class="alert alert-danger alert-dismissible fade show">
			<button type="button" class="btn-close" data-bs-dismiss="alert"></button><%=errMsg%></div>
		<%
		}
		%>

		<div class="text-end mb-3">
			<a href="<%=ORSView.FACULTY_REPORT_CTL%>" target="_blank"
				class="btn btn-outline-danger btn-sm">Print Faculty Report PDF</a> <a
				href="<%=ORSView.FACULTY_REPORT_CTL + "?type=doc"%>"
				class="btn btn-outline-primary btn-sm">Print Faculty Report DOC</a>
		</div>

		<form action="<%=ORSView.FACULTY_LIST_CTL%>" method="post">

			<div class="row g-2 mb-3 justify-content-center">
				<div class="col-md-3">
					<input type="text" name="mobileNo" value="" class="form-control"
						placeholder="Search by mobile no.">
				</div>
				<div class="col-md-3">
					<%=HTMLUtility.getList("collegeId", "", collegeList).replace("<select", "<select class='form-select'")%>
				</div>
				<div class="col-md-auto d-grid">
					<input type="submit" name="operation" class="btn btn-dark"
						value="<%=BaseCtl.OP_SEARCH%>">
				</div>
			</div>

			<div class="table-responsive">
				<table
					class="table table-bordered table-striped table-hover text-center align-middle">
					<thead class="table-dark">
						<tr>
							<th><input type="checkbox" class="form-check-input me-1"
								onclick="document.querySelectorAll('input[name=ids]').forEach(c=>c.checked=this.checked)">Select
								All</th>
							<th>S No.</th>
							<th>College Name</th>
							<th>First Name</th>
							<th>Last Name</th>
							<th>Email</th>
							<th>Mobile No.</th>
							<th>Address</th>
							<th>Gender</th>
							<th>Date of Birth</th>
							<th>Edit</th>
						</tr>
					</thead>
					<tbody>
						<%
						while (it.hasNext()) {
							FacultyBean bean = it.next();
						%>
						<tr>
							<td><input type="checkbox" name="ids"
								class="form-check-input" value="<%=bean.getId()%>"></td>
							<td><%=index++%></td>
							<td><%=bean.getCollegeName()%></td>
							<td><%=bean.getFirstName()%></td>
							<td><%=bean.getLastName()%></td>
							<td><%=bean.getEmail()%></td>
							<td><%=bean.getMobileNo()%></td>
							<td><%=bean.getAddress()%></td>
							<td><%=bean.getGender()%></td>
							<td><%=bean.getDob()%></td>
							<td><a
								href="<%=ORSView.FACULTY_CTL + "?id=" + bean.getId()%>"
								class="btn btn-warning btn-sm">Edit</a></td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>

			<input type="hidden" name="pageNo" value="<%=pageNo%>">

			<div class="d-flex justify-content-between">
				<input type="submit" name="operation" class="btn btn-dark"
					<%=pageNo == 1 ? "disabled" : ""%> value="<%=BaseCtl.OP_PREVIOUS%>">
				<input type="submit" name="operation" class="btn btn-danger"
					value="<%=BaseCtl.OP_DELETE%>"> <input type="submit"
					name="operation" class="btn btn-dark"
					<%=nextList.size() == 0 ? "disabled" : ""%>
					value="<%=BaseCtl.OP_NEXT%>">
			</div>

		</form>
	</div>

	<%@ include file="Footer.jsp"%>
</body>
</html>