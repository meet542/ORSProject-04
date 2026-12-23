<!DOCTYPE html>
<%@page import="in.co.rays.proj4.util.HTMLUtility"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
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
	List<RoleBean> roleList = (List) request.getAttribute("roleList");
	String succMsg = ServletUtility.getSuccessMessage(request);
	String errMsg = ServletUtility.getErrorMessage(request);
	List<UserBean> list = ServletUtility.getList(request);
	List<UserBean> nextList = (List<UserBean>) request.getAttribute("nextList");
	int pageNo = ServletUtility.getPageNo(request);
	int pageSize = ServletUtility.getPageSize(request);
	int index = (pageNo - 1) * pageSize + 1;
	Iterator<UserBean> it = list.iterator();
	%>
	<%@ include file="Header.jsp"%>

	<div align="center">

		<h1>User List</h1>
		<h3 style="color: green"><%=succMsg%></h3>
		<h3 style="color: red"><%=errMsg%></h3>

		<button>
			<a href="<%=ORSView.USER_REPORT_CTL%>">Print User Report</a>
		</button>
		<button>
			<a href="<%=ORSView.JAVA_DOC_VIEW%>" target="_blank">Print Java
				Doc</a>
		</button>

		<form action="<%=ORSView.USER_LIST_CTL%>" method="post">

			<!--========================Table for searching=================================-->
			<table>
				<tr>
					<td><input type="text" name="firstName" value=""
						placeholder="search by firstName"></td>

					<td><input type="text" name="lastName" value=""
						placeholder="search by lastName"></td>

					<td><%=HTMLUtility.getList("roleId", "", roleList)%></td>

					<td><input type="date" name="dob" value=""></td>

					<td><input type="submit" name="operation"
						value="<%=BaseCtl.OP_SEARCH%>"></td>
				</tr>
			</table>

			<!--==========================User List Table===================================-->
			<table border="1px" width="100%">
				<tr style="background: skyblue">
					<th><input type="checkbox"
						onclick="document.querySelectorAll('input[name=ids]').forEach(c=>c.checked=this.checked)">Select
						All</th>
					<th>S No.</th>
					<th>Photo</th>
					<th>First Name</th>
					<th>Last Name</th>
					<th>Login</th>
					<th>Gender</th>
					<th>Role</th>
					<th>D.O.B</th>
					<th>Edit</th>
				</tr>
				<%
				while (it.hasNext()) {
					UserBean bean = it.next();
					RoleModel model = new RoleModel();
					RoleBean Rbean = model.findByPk(bean.getRoleId());
				%>
				<tr align="center" style="background: light grey">
					<td><input type="checkbox" name="ids"
						value="<%=bean.getId()%>"></td>
					<td><%=index++%></td>
					<%-- <td><img
						src="<%=ORSView.UPLOAD_PHOTO_CTL%>?id=<%=bean.getId()%>"
						onerror="this.style.display='none';" alt="User Photo"
						class="rounded-circle border" width="30" height="30"
						style="object-fit: cover;"></td> --%>
					<td><img
						src="<%=ORSView.UPLOAD_PHOTO_CTL%>?id=<%=bean.getId()%>"
						onerror="this.style.display='none';" alt="User Photo"
						style="border-radius: 50%; border: 1px solid #999;" width="30"
						height="30"object-fit:cover;"></td>
					<td><%=bean.getFirstName()%></td>
					<td><%=bean.getLastName()%></td>
					<td><%=bean.getLogin()%></td>
					<td><%=bean.getGender()%></td>
					<td><%=Rbean.getName()%></td>
					<td><%=bean.getDob()%></td>
					<td><a href="<%=ORSView.USER_CTL + "?id=" + bean.getId()%>">Edit</a></td>
				</tr>

				<%
				}
				%>
			</table>

			<!-- ==========================Table for Buttons======================================-->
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

</body>
</html>