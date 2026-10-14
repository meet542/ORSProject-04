<!DOCTYPE html>
<%@page import="in.co.rays.proj4.model.RoleModel"%>
<%@page import="in.co.rays.proj4.bean.UserBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<%@page import="in.co.rays.proj4.bean.RoleBean"%>
<%@page import="java.util.Iterator"%>
<html>
<head>
<meta charset="UTF-8">
<title>User List</title>
</head>
<body>

	<%
	String succMsg = ServletUtility.getSuccessMessage(request);
	String errMsg = ServletUtility.getErrorMessage(request);
	List<UserBean> list = ServletUtility.getList(request);
	int pageNo = ServletUtility.getPageNo(request);
	int pageSize = ServletUtility.getPageSize(request);
	int index = (pageNo - 1) * pageSize + 1;
	Iterator<UserBean> it = list.iterator();
	%>
	<%@ include file="Header.jsp"%>

	<div align="center">

		<h3>User List</h3>
		<h3 style="color: green"><%=succMsg%></h3>
		<h3 style="color: red"><%=errMsg%></h3>

		<form>
			<table border="1px" width="100%">
				<tr style="background: skyblue">
					<th>S No.</th>
					<th>First Name</th>
					<th>Last Name</th>
					<th>Login</th>
					<th>Gender</th>
					<th>Role</th>
					<th>D.O.B</th>
				</tr>
				<%
				while (it.hasNext()) {
					UserBean bean = it.next();
					RoleModel model = new RoleModel();
					RoleBean Rbean = model.findByPk(bean.getRoleId());
				%>
				<tr align="center">

					<td><%=index++%></td>
					<td><%=bean.getFirstName()%></td>
					<td><%=bean.getLastName()%></td>
					<td><%=bean.getLogin()%></td>
					<td><%=bean.getGender()%></td>
					<td><%=Rbean.getName()%></td>
					<td><%=bean.getDob()%></td>
				</tr>

				<%
				}
				%>
			</table>
		</form>

	</div>

</body>
</html>