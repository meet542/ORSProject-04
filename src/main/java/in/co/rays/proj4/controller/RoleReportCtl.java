package in.co.rays.proj4.controller;

import java.util.List;

import in.co.rays.proj4.bean.RoleBean;
import in.co.rays.proj4.model.RoleModel;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/ctl/RoleReportCtl")
public class RoleReportCtl extends BaseReportCtl<RoleBean> {

	public List<RoleBean> getList() {
		
		RoleModel model = new RoleModel();
		List<RoleBean> roles = model.search(null, 0, 0);
		
		return roles;
	}

	public String getView() {
		return ORSView.ROLE_REPORT_VIEW;
	}

	public String getCompiledReportKey() {
		return "ROLE_LIST_COMPILED_REPORT";
	}

}
