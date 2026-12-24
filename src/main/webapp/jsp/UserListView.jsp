<!DOCTYPE html>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="in.co.rays.proj4.model.RoleModel"%>
<%@page import="in.co.rays.proj4.bean.UserBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<%@page import="in.co.rays.proj4.bean.RoleBean"%>
<%@page import="java.util.Iterator"%>
<html>
<head>
<meta charset="UTF-8">
<title>User List</title>
</head>
<body>
	<%
	List<RoleBean> roleList = (List) request.getAttribute("roleList");
	String succMsg = ServletUtility.getSuccessMessage(request);
	String errMsg = ServletUtility.getErrorMessage(request);
	List<UserBean> list = ServletUtility.getList(request);
	List<UserBean> nextList = (List<UserBean>) request.getAttribute("nextList");
	int pageNo = ServletUtility.getPageNo(request);
	int pageSize = ServletUtility.getPageSize(request);
	int index = (pageNo - 1) * pageSize + 1;
	Iterator<UserBean> it = list.iterator();
	%>

	<%@include file="Header.jsp"%>

	<div class="container my-4">

		<h3 class="text-center mb-3">User List</h3>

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
			<a href="<%=ORSView.USER_REPORT_CTL%>" target="_blank"
				class="btn btn-outline-danger btn-sm">Print User Report PDF</a> <a
				href="<%=ORSView.USER_REPORT_CTL + "?type=doc"%>"
				class="btn btn-outline-primary btn-sm">Print User Report DOC</a> <a
				href="<%=ORSView.JAVA_DOC_VIEW%>" target="_blank"
				class="btn btn-outline-secondary btn-sm">Print Java Doc</a>
		</div>

		<form action="<%=ORSView.USER_LIST_CTL%>" method="post">

			<div class="row g-2 mb-3">
				<div class="col-md">
					<input type="text" name="firstName" value="" class="form-control"
						placeholder="Search by first name">
				</div>
				<div class="col-md">
					<input type="text" name="lastName" value="" class="form-control"
						placeholder="Search by last name">
				</div>
				<div class="col-md">
					<%=HTMLUtility.getList("roleId", "", roleList).replace("<select", "<select class='form-select'")%>
				</div>
				<div class="col-md">
					<input type="date" name="dob" value="" class="form-control">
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
							<th>Photo</th>
							<th>First Name</th>
							<th>Last Name</th>
							<th>Login</th>
							<th>Gender</th>
							<th>Role</th>
							<th>D.O.B</th>
							<th>Edit</th>
						</tr>
					</thead>
					<tbody>
						<%
						while (it.hasNext()) {
							UserBean bean = it.next();
							RoleModel model = new RoleModel();
							RoleBean Rbean = model.findByPk(bean.getRoleId());
						%>
						<tr>
							<td><input type="checkbox" name="ids"
								class="form-check-input" value="<%=bean.getId()%>"></td>
							<td><%=index++%></td>
							<td><img
								src="<%=ORSView.UPLOAD_PHOTO_CTL%>?id=<%=bean.getId()%>"
								onerror="this.style.display='none';" alt="User Photo"
								class="rounded-circle border object-fit-cover" width="30"
								height="30"></td>
							<td><%=bean.getFirstName()%></td>
							<td><%=bean.getLastName()%></td>
							<td><%=bean.getLogin()%></td>
							<td><%=bean.getGender()%></td>
							<td><%=Rbean.getName()%></td>
							<td><%=bean.getDob()%></td>
							<td><a href="<%=ORSView.USER_CTL + "?id=" + bean.getId()%>"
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

	<%@include file="Footer.jsp"%>
</body>
</html>