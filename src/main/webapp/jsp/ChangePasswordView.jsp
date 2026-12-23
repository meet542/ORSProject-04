<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@page import="in.co.rays.proj4.util.DataUtility"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<html>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password</title>
</head>
<body>

<%
	String succ = ServletUtility.getSuccessMessage(request);
	String error = ServletUtility.getErrorMessage(request);
	%>

	<%@ include file="Header.jsp"%>

	<div align="center">

		<h1>Change Password</h1>

		<h3 style="color: green"><%=succ%></h3>
		<h3 style="color: red"><%=error%></h3>

		<form action="<%=ORSView.CHANGE_PASSWORD_CTL%>" method="post">
			<table>

				<tr>
					<th>Login</th>
					<td><input type="text" name="login"
						placeholder="Enter login id" value=""></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("login", request)%></td>
				</tr>
				
				<tr>
					<th>Old Password</th>
					<td><input type="text" name="oldPassword"
						placeholder="Enter Old Password" value=""></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("oldPassword", request)%></td>
				</tr>
				
				<tr>
					<th>New Password</th>
					<td><input type="text" name="newPassword"
						placeholder="Enter New Password" value=""></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("newPassword", request)%></td>
				</tr>

				<tr>
					<th></th>
					<td><input type="submit" name="operation"
						value="Go"></td>
				</tr>

			</table>

		</form>

	</div>

	<%@include file="Footer.jsp"%>

</body>
</html>