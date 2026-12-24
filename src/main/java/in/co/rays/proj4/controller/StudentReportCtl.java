package in.co.rays.proj4.controller;

import java.util.List;

import in.co.rays.proj4.bean.StudentBean;
import in.co.rays.proj4.model.StudentModel;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/ctl/StudentReportCtl")
public class StudentReportCtl extends BaseReportCtl<StudentBean>{

	@Override
	public List<StudentBean> getList() {
		
		StudentModel model = new StudentModel();
		
		List<StudentBean> students = model.search(null, 0, 0);
		
		return students;
	}
	
	@Override
	public String getView() {
		return ORSView.STUDENT_REPORT_VIEW;
	}

	@Override
	public String getCompiledReportKey() {
		return "STUDENT_LIST_COMPILED_REPORT";
	}

	

}
