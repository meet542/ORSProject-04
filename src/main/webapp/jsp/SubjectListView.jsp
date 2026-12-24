<%@page import="in.co.rays.proj4.bean.CourseBean"%>
<%@page import="in.co.rays.proj4.model.CourseModel"%>
<%@page import="in.co.rays.proj4.controller.BaseCtl"%>
<%@page import="in.co.rays.proj4.bean.SubjectBean"%>
<%@page import="java.util.Iterator"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Subject List</title>
</head>
<body>

	<%
	String succMsg = ServletUtility.getSuccessMessage(request);
	String errMsg = ServletUtility.getErrorMessage(request);
	List<SubjectBean> list = ServletUtility.getList(request);
	List<SubjectBean> nextList = (List<SubjectBean>) request.getAttribute("nextList");
	int pageNo = ServletUtility.getPageNo(request);
	int pageSize = ServletUtility.getPageSize(request);
	int index = (pageNo - 1) * pageSize + 1;
	Iterator<SubjectBean> it = list.iterator();
	%>
	<%@ include file="Header.jsp"%>

	<div align="center">

		<h1>Subject List</h1>
		<h3 style="color: green"><%=succMsg%></h3>
		<h3 style="color: red"><%=errMsg%></h3>

		<button>
			<a href="<%=ORSView.SUBJECT_REPORT_CTL%>" target="_blank">Print
				Subject Report PDF</a>
		</button>
		<button>
			<a href="<%=ORSView.SUBJECT_REPORT_CTL + "?type=doc"%>">Print
				Subject Report DOC</a>
		</button>

		<form action="<%=ORSView.SUBJECT_LIST_CTL%>" method="post">

			<table border="1px" width="100%">

				<tr style="background: skyblue">
					<th><input type="checkbox"
						onclick="document.querySelectorAll('input[name=ids]').forEach(c=>c.checked=this.checked)">Select
						All</th>
					<th>S No.</th>
					<th>Name</th>
					<th>Description</th>
					<th>Course</th>
					<th>Edit</th>
				</tr>

				<%
				while (it.hasNext()) {
					SubjectBean bean = it.next();
					CourseModel model = new CourseModel();
					CourseBean cBean = model.findByPk(bean.getCourseId());
				%>
				<tr align="center">
					<td><input type="checkbox" name="ids"
						value="<%=bean.getId()%>"></td>

					<td><%=index++%></td>
					<td><%=bean.getName()%></td>
					<td><%=bean.getDescription()%></td>
					<td><%=cBean.getName()%></td>
					<td><a href="<%=ORSView.SUBJECT_CTL + "?id=" + bean.getId()%>">Edit</a></td>
				</tr>
				<%
				}
				%>
			</table>

			<input type="hidden" name="pageNo" value="<%=pageNo%>">

			<table width="100%">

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

	<%@ include file="Footer.jsp"%>

</body>
</html>