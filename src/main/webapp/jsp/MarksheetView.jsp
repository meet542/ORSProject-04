<!DOCTYPE html>
<%@page import="in.co.rays.proj4.bean.MarksheetBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<%@page import="in.co.rays.proj4.controller.MarksheetCtl"%>
<%@page import="in.co.rays.proj4.controller.LoginCtl"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<html>
<head>
<meta charset="UTF-8">
<title>Add Marksheet</title>
</head>
<body>


	<%
	String succ = ServletUtility.getSuccessMessage(request);
	String error = ServletUtility.getErrorMessage(request);
	List<MarksheetBean> nameList = (List) request.getAttribute("nameList");
	%>

	<%@ include file="Header.jsp"%>

	<div align="center">

		<h1>Add Marksheet</h1>

		<h3 style="color: green"><%=succ%></h3>
		<h3 style="color: red"><%=error%></h3>

		<form action="<%=ORSView.MARKSHEET_CTL%>" method="post">

			<table>
			
				<tr>
					<th>Roll No.</th>
					<td><input type="text" name="rollNo"
						placeholder="Enter Roll No." value=""></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("rollNo", request)%></td>
				</tr>

				<tr>
					<th>Name</th>
					<td><%=HTMLUtility.getList("nameList", "", nameList) %></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("name", request)%></td>
				</tr>
				
				<%-- <tr>
					<th>Student Id<font color="red">*</font></th>
					<td><input type="text" name="studentId" value=""
						placeholder="Enter Student ID"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("studentId", request)%></td>
				</tr>
 --%>
				<tr>
					<th>Physics marks</th>
					<td><input type="text" name="physics"
						placeholder="Enter physics maks" value=""></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("physics", request)%></td>
				</tr>

				<tr>
					<th>Chemistry marks</th>
					<td><input type="text" name="chemistry"
						placeholder="Enter chemistry maks" value=""></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("chemistry", request)%></td>
				</tr>
				
				<tr>
					<th>Maths marks</th>
					<td><input type="text" name="maths"
						placeholder="Enter maths maks" value=""></td>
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