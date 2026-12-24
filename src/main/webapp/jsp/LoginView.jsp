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

	<div class="container my-4">
		<div class="row justify-content-center">
			<div class="col-md-6 col-lg-4">
				<div class="card shadow">
					<div class="card-body p-4">

						<h3 class="text-center mb-3"><%=ms.get("login.title")%></h3>

						<%
						if (!succMsg.isEmpty()) {
						%>
						<div class="alert alert-success alert-dismissible fade show">
							<button type="button" class="btn-close" data-bs-dismiss="alert"></button><%=succMsg%></div>
						<%
						}
						%>

						<%
						if (!errMsg.isEmpty()) {
						%>
						<div class="alert alert-danger alert-dismissible fade show">
							<button type="button" class="btn-close" data-bs-dismiss="alert"></button><%=errMsg%></div>
						<%
						}
						%>

						<form action="<%=ORSView.LOGIN_CTL%>" method="post">

							<div class="mb-3">
								<label class="form-label"><%=ms.get("login.userid")%></label> <input
									type="text" name="login" class="form-control"
									placeholder="Enter login Id" value="">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("login", request)%></div>
							</div>

							<div class="mb-3">
								<label class="form-label"><%=ms.get("login.password")%></label>
								<input type="password" name="password" class="form-control"
									placeholder="Enter password" value="">
								<div class="text-danger small"><%=ServletUtility.getErrorMessage("password", request)%></div>
							</div>

							<div class="d-grid">
								<input type="submit" name="operation" class="btn btn-dark"
									value="<%=LoginCtl.OP_SIGNIN%>">
							</div>

						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

	<%@include file="Footer.jsp"%>
</body>
</html>