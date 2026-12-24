<!DOCTYPE html>
<%@page import="in.co.rays.proj4.util.MessageSource"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="in.co.rays.proj4.bean.MarksheetBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<%@page import="java.util.Iterator"%>
<html>
<head>
<meta charset="UTF-8">
<title><%=MessageSource.getInstance().get("marksheet.list.title")%></title>
</head>
<body>
	<%
	String succMsg = ServletUtility.getSuccessMessage(request);
	String errMsg = ServletUtility.getErrorMessage(request);
	List<MarksheetBean> list = ServletUtility.getList(request);
	List<MarksheetBean> nextList = (List<MarksheetBean>) request.getAttribute("nextList");
	int pageNo = ServletUtility.getPageNo(request);
	int pageSize = ServletUtility.getPageSize(request);
	int index = (pageNo - 1) * pageSize + 1;
	Iterator<MarksheetBean> it = list.iterator();
	%>
	<%@ include file="Header.jsp"%>

	<div class="container my-4">

		<h3 class="text-center mb-3"><%=ms.get("marksheet.list.title")%></h3>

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
			<a href="<%=ORSView.MARKSHEET_REPORT_CTL%>" target="_blank"
				class="btn btn-outline-danger btn-sm">Print Marksheet Report PDF</a>
			<a href="<%=ORSView.MARKSHEET_REPORT_CTL + "?type=doc"%>"
				class="btn btn-outline-primary btn-sm">Print Marksheet Report
				DOC</a>
		</div>

		<form action="<%=ORSView.MARKSHEET_LIST_CTL%>" method="post">

			<div class="table-responsive">
				<table
					class="table table-bordered table-striped table-hover text-center align-middle">
					<thead class="table-dark">
						<tr>
							<th><input type="checkbox" class="form-check-input me-1"
								onclick="document.querySelectorAll('input[name=ids]').forEach(c=>c.checked=this.checked)">Select
								All</th>
							<th>S No.</th>
							<th>Name</th>
							<th>Roll No.</th>
							<th>Physics</th>
							<th>Chemistry</th>
							<th>Maths</th>
							<th>Edit</th>
						</tr>
					</thead>
					<tbody>
						<%
						while (it.hasNext()) {
							MarksheetBean bean = it.next();
						%>
						<tr>
							<td><input type="checkbox" name="ids"
								class="form-check-input" value="<%=bean.getId()%>"></td>
							<td><%=index++%></td>
							<td><%=bean.getName()%></td>
							<td><%=bean.getRollNo()%></td>
							<td><%=bean.getPhysics()%></td>
							<td><%=bean.getChemistry()%></td>
							<td><%=bean.getMaths()%></td>
							<td><a
								href="<%=ORSView.MARKSHEET_CTL + "?id=" + bean.getId()%>"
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