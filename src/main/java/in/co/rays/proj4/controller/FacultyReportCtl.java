package in.co.rays.proj4.controller;

import java.util.List;

import in.co.rays.proj4.bean.FacultyBean;
import in.co.rays.proj4.model.FacultyModel;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/ctl/FacultyReportCtl")
public class FacultyReportCtl extends BaseReportCtl<FacultyBean>{

	@Override
	public List<FacultyBean> getList() {
		
		FacultyModel model = new FacultyModel();
		
		List<FacultyBean> faculties = model.search(null, 0, 0);
		
		return faculties;
	}
	
	@Override
	public String getView() {
		return ORSView.FACULTY_REPORT_VIEW;
	}

	@Override
	public String getCompiledReportKey() {
		return "FACULTY_LIST_COMPILED_REPORT";
	}

}
