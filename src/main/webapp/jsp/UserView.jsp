<!DOCTYPE html>
<%@page import="java.util.HashMap"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="java.beans.beancontext.BeanContext"%>
<%@page import="in.co.rays.proj4.util.DataUtility"%>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<%@page import="in.co.rays.proj4.bean.RoleBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.controller.UserCtl"%>
<%@page import="in.co.rays.proj4.controller.LoginCtl"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<html>
<head>
<meta charset="UTF-8">
<title>Add User</title>
</head>
<body>

	<jsp:useBean id="bean" class="in.co.rays.proj4.bean.UserBean"
		scope="request"></jsp:useBean>

	<%
	String succ = ServletUtility.getSuccessMessage(request);
	String error = ServletUtility.getErrorMessage(request);
	List<RoleBean> roleList = (List) request.getAttribute("roleList");
	HashMap<String, String> map = new HashMap<String, String>();
	map.put("Male", "Male");
	map.put("Female", "Female");
	%>

	<%@ include file="Header.jsp"%>

	<div align="center">

		<h1 align="center"><%=bean != null && bean.getId() > 0 ? "Update User" : "Add User"%></h1>

		<h3 style="color: green"><%=succ%></h3>
		<h3 style="color: red"><%=error%></h3>

		<div align="center">
			<%
			if (bean.getId() > 0) {
			%>

			<form action="<%=ORSView.UPLOAD_PHOTO_CTL%>" method="POST"
				enctype="multipart/form-data">

				<input type="hidden" name="id" value="<%=bean.getId()%>">

				<table>

					<tr>
						<th>Photo</th>
					</tr>

					<tr>
						<td align="center"><img
							src="<%=ORSView.UPLOAD_PHOTO_CTL%>?id=<%=bean.getId()%>"
							width="80" height="80"></td>
					</tr>

					<tr>
						<td align="center"><input type="file" name="photo"></td>
					</tr>

					<tr>
						<td align="center"><input type="submit" value="Upload Photo">
						</td>
					</tr>

				</table>

			</form>

			<%
			}
			%>
		</div>

		<form action="<%=ORSView.USER_CTL%>" method="post">

			<input type="hidden" name="id"
				value="<%=DataUtility.getStringData(bean.getId())%>">

			<table>


				<tr>
					<th>First Name</th>
					<td><input type="text" name="firstName"
						placeholder="Enter first name"
						value="<%=DataUtility.getStringData(bean.getFirstName())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("firstName", request)%></td>
				</tr>

				<tr>
					<th>Last Name</th>
					<td><input type="text" name="lastName"
						placeholder="Enter last name"
						value="<%=DataUtility.getStringData(bean.getLastName())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("lastName", request)%></td>
				</tr>

				<tr>
					<th>Login</th>
					<td><input type="text" name="login" placeholder="Enter login"
						value="<%=DataUtility.getStringData(bean.getLogin())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("login", request)%></td>
				</tr>


				<tr>
					<th>Password</th>
					<td><input type="password" name="password"
						placeholder="Enter password"
						value="<%=DataUtility.getStringData(bean.getPassword())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("password", request)%></td>
				</tr>

				<tr>
					<th>Confirm Password</th>
					<td><input type="password" name="confirmPassword"
						placeholder="Enter confim password"
						value="<%=DataUtility.getStringData(bean.getPassword())%>"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("confirmPassword", request)%></td>
				</tr>


				<tr>
					<th>Gender</th>
					<td><%=HTMLUtility.getList("gender", DataUtility.getStringData(bean.getGender()), map)%></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("gender", request)%></td>
				</tr>

				<tr>
					<th>Role</th>
					<td><%=HTMLUtility.getList("roleId", DataUtility.getStringData(bean.getRoleId()), roleList)%></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("roleId", request)%></td>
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