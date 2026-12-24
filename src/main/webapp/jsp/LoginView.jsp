<!DOCTYPE html>

<%@page import="in.co.rays.proj4.controller.LoginCtl"%>

<%@page import="in.co.rays.proj4.util.ServletUtility"%>

<html>

<head>

<meta charset="UTF-8">

<title>Login Page</title>

</head>

<body>

	<%
	String errMsg = ServletUtility.getErrorMessage(request);

	String succMsg = ServletUtility.getSuccessMessage(request);
	%>

	<%@ include file="Header.jsp"%>

	<div align="center">

		<h1><%=ms.get("login.title")%></h1>

		<h3 style="color: green"><%=succMsg%></h3>

		<h3 style="color: red"><%=errMsg%></h3>

		<form action="<%=ORSView.LOGIN_CTL%>" method="post">

			<table>

				<tr>

					<th><%=ms.get("login.userid")%></th>

					<td><input type="text" name="login"
						placeholder="Enter login Id" value=""></td>

					<td style="color: red"><%=ServletUtility.getErrorMessage("login", request)%></td>

				</tr>

				<tr>

					<th><%=ms.get("login.password")%></th>

					<td><input type="password" name="password"
						placeholder="Enter password" value=""></td>

					<td style="color: red"><%=ServletUtility.getErrorMessage("password", request)%></td>

				</tr>

				<tr>

					<th></th>

					<td><input type="submit" name="operation"
						value="<%=LoginCtl.OP_SIGNIN%>"></td>

				</tr>

			</table>

		</form>

	</div>

	<%@include file="Footer.jsp"%>

</body>

</html>