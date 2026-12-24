<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="in.co.rays.proj4.bean.StudentBean"%>
<%@page import="java.util.Iterator"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<%@page import="java.util.List"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student List</title>
</head>
<body>
	<%
	String succMsg = ServletUtility.getSuccessMessage(request);
	String errMsg = ServletUtility.getErrorMessage(request);
	List<StudentBean> list = ServletUtility.getList(request);
	List<StudentBean> nextList = (List<StudentBean>) request.getAttribute("nextList");
	int pageNo = ServletUtility.getPageNo(request);
	int pageSize = ServletUtility.getPageSize(request);
	int index = (pageNo - 1) * pageSize + 1;
	Iterator<StudentBean> it = list.iterator();
	%>

	<%@include file="Header.jsp"%>

	<div align="center">

		<h1>Student List</h1>
		<h3 style="color: green"><%=succMsg%></h3>
		<h3 style="color: red"><%=errMsg%></h3>

		<button>
			<a href="<%=ORSView.STUDENT_REPORT_CTL%>" target="_blank">Print
				Student Report PDF</a>
		</button>
		<button>
			<a href="<%=ORSView.STUDENT_REPORT_CTL + "?type=doc"%>">Print
				Student Report DOC</a>
		</button>

		<form action="<%=ORSView.STUDENT_LIST_CTL%>" method="post">

			<table border="1px" width="100%">

				<tr style="background: skyblue">
					<th><input type="checkbox"
						onclick="document.querySelectorAll('input[name=ids]').forEach(c=>c.checked=this.checked)">Select
						All</th>
					<th>S No.</th>
					<th>College Name</th>
					<th>First Name</th>
					<th>Last Name</th>
					<th>Email</th>
					<th>Mobile No.</th>
					<th>Date of Birth</th>
					<th>Edit</th>
				</tr>

				<%
				while (it.hasNext()) {
					StudentBean bean = it.next();
				%>
				<tr align="center">
					<td><input type="checkbox" name="ids"
						value="<%=bean.getId()%>"></td>
					<td><%=index++%></td>
					<td><%=bean.getCollegeName()%></td>
					<td><%=bean.getFirstName()%></td>
					<td><%=bean.getLastName()%></td>
					<td><%=bean.getEmail()%></td>
					<td><%=bean.getMobileNo()%></td>
					<td><%=bean.getDob()%></td>
					<td><a href="<%=ORSView.STUDENT_CTL + "?id=" + bean.getId()%>">Edit</a></td>

				</tr>
				<%
				}
				%>
			</table>

			<table width="100%">
				<input type="hidden" name="pageNo" value="<%=pageNo%>">
				<tr>
					<td><input type="submit" name="operation"
						<%=pageNo == 1 ? "disabled" : ""%>
						value="<%=BaseCtl.OP_PREVIOUS%>"></td>
					<td align="center"><input type="submit" name="operation"
						value="<%=BaseCtl.OP_DELETE%>"></td>
					<td align="right"><input type="submit" name="operation"
						<%=nextList.size() == 0 ? "disabled" : ""%>
						value="<%=BaseCtl.OP_NEXT%>"></td>
				</tr>
			</table>

		</form>
	</div>

	<%@ include file="Footer.jsp"%>

</body>
</html>