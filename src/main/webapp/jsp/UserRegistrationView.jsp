<!DOCTYPE html>

<%@page import="java.util.HashMap"%>

<%@page import="in.co.rays.proj4.util.ServletUtility"%>

<%@page import="in.co.rays.proj4.controller.UserRegistrationCtl"%>

<%@page import="in.co.rays.proj4.util.DataUtility"%>

<%@page import="in.co.rays.proj4.util.HTMLUtility"%>

<html>

<head>

<meta charset="ISO-8859-1">

<title>User Registration Page</title>

</head>

<body>

	<jsp:useBean id="bean" class="in.co.rays.proj4.bean.UserBean"
		scope="request"></jsp:useBean>

	<%
	String succ = ServletUtility.getSuccessMessage(request);

	String error = ServletUtility.getErrorMessage(request);

	HashMap<String, String> map = new HashMap<String, String>();

	map.put("Male", "Male");

	map.put("Female", "Female");
	%>

	<%@ include file="Header.jsp"%>

	<form action="<%=ORSView.USER_REGISTRATION_CTL%>" method="post">

		<div align="center">

			<h1>Registration</h1>

			<h3 style="color: green"><%=succ%></h3>

			<h3 style="color: red"><%=error%></h3>

			<table>

				<tr>

					<th>First Name<font color="red">*</font></th>

					<td><input type="text" name="firstName" value=""
						placeholder="Enter first name"></td>

					<td style="color: red"><%=ServletUtility.getErrorMessage("firstName", request)%></td>

				</tr>

				<tr>

					<th>Last Name<font color="red">*</font></th>

					<td><input type="text" name="lastName" value=""
						placeholder="Enter last name"></td>

					<td style="color: red"><%=ServletUtility.getErrorMessage("lastName", request)%></td>

				</tr>

				<tr>

					<th>Login<font color="red">*</font></th>

					<td><input type="text" name="login" value=""
						placeholder="Enter login ID"></td>

					<td style="color: red"><%=ServletUtility.getErrorMessage("login", request)%></td>

				</tr>

				<tr>

					<th>Password<font color="red">*</font></th>

					<td><input type="password" name="password" value=""
						placeholder="Enter password"></td>

					<td style="color: red"><%=ServletUtility.getErrorMessage("password", request)%></td>

				</tr>

				<tr>

					<th>Confirm Password<font color="red">*</font></th>

					<td><input type="password" name="confirmPassword" value=""
						placeholder="Re-enter password"></td>

					<td style="color: red"><%=ServletUtility.getErrorMessage("confirmPassword", request)%></td>

				</tr>

				<tr>

					<th>Gender</th>

					<td><%=HTMLUtility.getList("gender", DataUtility.getStringData(bean.getGender()), map)%></td>

					<td style="color: red"><%=ServletUtility.getErrorMessage("gender", request)%></td>

				</tr>

				<tr>

					<th>DOB<font color="red">*</font></th>

					<td><input type="date" name="dob" value=""></td>

					<td style="color: red"><%=ServletUtility.getErrorMessage("dob", request)%></td>

				</tr>

				<tr>

					<th></th>

					<td><input type="submit" name="operation"
						value="<%=UserRegistrationCtl.OP_SIGN_UP%>"></td>

				</tr>

			</table>

		</div>

	</form>

	<%@ include file="Footer.jsp"%>

</body>

</html>