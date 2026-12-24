<!DOCTYPE html>
<%@page import="in.co.rays.proj4.bean.StudentBean"%>
<%@page import="in.co.rays.proj4.bean.MarksheetBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<%@page import="in.co.rays.proj4.controller.MarksheetCtl"%>
<%@page import="in.co.rays.proj4.controller.LoginCtl"%>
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

	<div align="center">

		<h1><%=bean != null && bean.getId() > 0 ? "Update Marksheet" : "Add Marksheet"%></h1>

		<h3 style="color: green"><%=succ%></h3>
		<h3 style="color: red"><%=error%></h3>

		<form action="<%=ORSView.MARKSHEET_CTL%>" method="post">

		<input type="hidden" name="id" value ="<%=DataUtility.getStringData(bean.getId())%>">

			<table>

				<tr>
					<th><%=ms.get("marksheet.rollno")%></th>
					<td><input type="text" name="rollNo"
						placeholder="Enter Roll No."
						value="<%=DataUtility.getStringData(bean.getRollNo())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("rollNo", request)%></td>
				</tr>

				<tr>
					<th><%=ms.get("marksheet.name")%></th>
					<td><%=HTMLUtility.getList("studentId", DataUtility.getStringData(bean.getStudentId()), studentList)%></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("studentId", request)%></td>
				</tr>

				<%-- <tr>
					<th>Student Id<font color="red">*</font></th>
					<td><input type="text" name="studentId" value=""
						placeholder="Enter Student ID"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("studentId", request)%></td>
				</tr> --%>

				<tr>
					<th><%=ms.get("marksheet.")%></th>
					<td><input type="text" name="physics"
						placeholder="Enter physics maks"
						value="<%=DataUtility.getStringData(bean.getPhysics())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("physics", request)%></td>
				</tr>

				<tr>
					<th>Chemistry marks</th>
					<td><input type="text" name="chemistry"
						placeholder="Enter chemistry maks"
						value="<%=DataUtility.getStringData(bean.getChemistry())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("chemistry", request)%></td>
				</tr>

				<tr>
					<th>Maths marks</th>
					<td><input type="text" name="maths"
						placeholder="Enter maths maks"
						value="<%=DataUtility.getStringData(bean.getMaths())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("maths", request)%></td>
				</tr>

				<tr>
					<th></th>
					<td><input type="submit" name="operation"
						value="<%=MarksheetCtl.OP_SAVE%>"></td>
				</tr>

			</table>

		</form>

	</div>

	<%@include file="Footer.jsp"%>

</body>
</html>