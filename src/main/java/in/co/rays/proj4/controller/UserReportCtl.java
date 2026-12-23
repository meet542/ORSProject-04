package in.co.rays.proj4.controller;

import java.util.List;

import in.co.rays.proj4.bean.UserBean;
import in.co.rays.proj4.model.UserModel;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/ctl/UserReportCtl")
public class UserReportCtl extends BaseReportCtl<UserBean> {
	
	public List<UserBean> getList() {
		UserModel model = new UserModel();
		@SuppressWarnings("unchecked")
		List<UserBean> users = model.search(null, 0, 0);
		return users;
	}

	
	public String getView() {
		return ORSView.USER_REPORT_VIEW;
	}

	
	public String getCompiledReportKey() {
		return "USER_LIST_COMPILED_REPORT";
	}
}
