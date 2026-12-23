<!DOCTYPE html>
<%@page import="java.util.HashMap"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="javax.management.relation.RoleList"%>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<%@page import="in.co.rays.proj4.util.DataUtility"%>
<%@page import="in.co.rays.proj4.bean.CollegeBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.controller.FacultyCtl"%>
<%@page import="in.co.rays.proj4.controller.LoginCtl"%>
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

	<div align="center">

		<h1>
			<%=bean != null && bean.getId() > 0 ? "Update Faculty" : "Add Faculty"%>
		</h1>

		<h3 style="color: green"><%=succ%></h3>
		<h3 style="color: red"><%=error%></h3>

		<form action="<%=ORSView.FACULTY_CTL%>" method="post">

			<table>

				<input type="hidden" name="id"
					value="<%=DataUtility.getStringData(bean.getId())%>">

				<tr>
					<th>College</th>
					<td><%=HTMLUtility.getList("clgId", DataUtility.getStringData(bean.getCollegeId()), collegeList)%></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("clgId", request)%></td>
				</tr>

				<tr>
					<th>First Name</th>
					<td><input type="text" name="firstName"
						placeholder="Enter faculty's first name"
						value="<%=DataUtility.getStringData(bean.getFirstName())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("firstName", request)%></td>
				</tr>

				<tr>
					<th>Last Name</th>
					<td><input type="text" name="lastName"
						placeholder="Enter faculty last name"
						value="<%=DataUtility.getStringData(bean.getLastName())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("lastName", request)%></td>
				</tr>

				<tr>
					<th>Email</th>
					<td><input type="text" name="email"
						placeholder="Enter faculty's email"
						value="<%=DataUtility.getStringData(bean.getEmail())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("email", request)%></td>
				</tr>

				<tr>
					<th>Mobile No.</th>
					<td><input type="text" name="mobileNo"
						placeholder="Enter faculty's mobile No."
						value="<%=DataUtility.getStringData(bean.getMobileNo())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("mobileNo", request)%></td>
				</tr>

				<tr>
					<th>Address</th>
					<td><input type="text" name="address"
						placeholder="Enter faculty's address"
						value="<%=DataUtility.getStringData(bean.getAddress())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("address", request)%></td>
				</tr>

				<tr>
					<th>Gender</th>
					<td><%=HTMLUtility.getList("gender", DataUtility.getStringData(bean.getGender()), map)%></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("gender", request)%></td>
				</tr>

				<tr>
					<th>D.O.B</th>
					<td><input type="date" name="dob"
						value="<%=DataUtility.getStringData(bean.getDob())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("dob", request)%></td>
				</tr>

				<tr>
					<th></th>
					<td><input type="submit" name="operation"
						value="<%=bean != null && bean.getId() > 0 ? BaseCtl.OP_UPDATE : BaseCtl.OP_SAVE%>"></td>
				</tr>

			</table>

		</form>

	</div>

	<%@include file="Footer.jsp"%>
</body>
</html>