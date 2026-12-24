package in.co.rays.proj4.controller;

import java.util.List;

import in.co.rays.proj4.bean.CourseBean;
import in.co.rays.proj4.model.CourseModel;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/ctl/CourseReportCtl")
public class CourseReportCtl extends BaseReportCtl<CourseBean>{

	@Override
	public List<CourseBean> getList() {
		
		CourseModel model = new CourseModel();
		
		List<CourseBean> Courses = model.search(null, 0, 0);
		
		return Courses;
	}
	
	@Override
	public String getView() {
		
		return ORSView.COURSE_REPORT_VIEW;
	}

	@Override
	public String getCompiledReportKey() {
		return "COURSE_LIST_COMPILED_REPORT";
	}

}
