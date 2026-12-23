<%@page import="in.co.rays.proj4.util.MessageSource"%>
<%@page import="in.co.rays.proj4.controller.ORSView"%>
<%@page import="in.co.rays.proj4.bean.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ORS Project</title>
</head>
<body>

	<%
	MessageSource ms = MessageSource.getInstance();
	UserBean user = (UserBean) session.getAttribute("user");
	String role = (String) session.getAttribute("role");
	boolean isLogin = user != null;
	String welcomeMsg = "Hii, ";
	String locale = ms.getLanguage();
	%>

	<table>

		<tr style="width: 100%;">

			<td style="width: 98%;">
				<%
				if (isLogin) {
				%>
				<div>

					<h2><%=welcomeMsg + user.getFirstName() + "(" + role + ")"%></h2>
					<a href="<%=ORSView.ROLE_CTL%>">Add Role</a> | <a
						href="<%=ORSView.ROLE_LIST_CTL%>">Role List</a> | <a
						href="<%=ORSView.USER_CTL%>">Add User</a> | <a
						href="<%=ORSView.USER_LIST_CTL%>">User List</a> | <a
						href="<%=ORSView.COLLEGE_CTL%>">Add College</a> | <a
						href="<%=ORSView.COLLEGE_LIST_CTL%>">College List</a> | <a
						href="<%=ORSView.FACULTY_CTL%>">Add Faculty</a> | <a
						href="<%=ORSView.FACULTY_LIST_CTL%>">Faculty List</a> | <a
						href="<%=ORSView.COURSE_CTL%>">Add Course</a> | <a
						href="<%=ORSView.COURSE_LIST_CTL%>">Course List</a> | <a
						href="<%=ORSView.STUDENT_CTL%>">Add Student</a> | <a
						href="<%=ORSView.STUDENT_LIST_CTL%>">Student List</a> | <a
						href="<%=ORSView.SUBJECT_CTL%>">Add Subject</a> | <a
						href="<%=ORSView.SUBJECT_LIST_CTL%>">Subject List</a> | <a
						href="<%=ORSView.MARKSHEET_CTL%>">Add Marksheet</a> | <a
						href="<%=ORSView.MARKSHEET_LIST_CTL%>">Marksheet List</a> | <a
						href="<%=ORSView.FORGET_PASSWORD_CTL%>">Forget Password</a>| <a
						href="<%=ORSView.CHANGE_PASSWORD_CTL%>">Change Password</a> <br>
					<a href="<%=ORSView.LOGIN_CTL + "?operation=logout"%>">Logout</a> |


				</div> <%
 }
 if (!isLogin) {
 %>

				<div>
					<h3>Hi, Guest</h3>

					<a href="<%=ORSView.WELCOME_CTL%>"><b>Welcome</b></a> | <a
						href="<%=ORSView.LOGIN_CTL%>"><b>Login</b></a> | <a
						href="<%=ORSView.USER_REGISTRATION_CTL%>"> <b>SignUp</b>
					</a>
				</div> <%
 }
 %>

			</td>

			<!-- Language Dropdown -->
			<td style="width: 120px; text-align: center;">

				<form style="margin: 0;">
					<select name="lang" onchange="this.form.submit()">

						<option value="en" <%=("en".equals(locale)) ? "selected" : ""%>>English</option>
						<option value="hi" <%=("hi".equals(locale)) ? "selected" : ""%>>Hindi</option>

					</select>
				</form>

			</td>


		</tr>

	</table>

	<hr>

</body>
</html>