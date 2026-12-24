package in.co.rays.proj4.controller;

import java.util.List;

import in.co.rays.proj4.bean.SubjectBean;
import in.co.rays.proj4.model.SubjectModel;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/ctl/SubjectReportCtl")
public class SubjectReportCtl extends BaseReportCtl<SubjectBean>{

	@Override
	public List<SubjectBean> getList() {
		
		SubjectModel model = new SubjectModel();
		
		List<SubjectBean> subjects = model.search(null, 0, 0);
		
		return subjects;
	}
	
	@Override
	public String getView() {
		return ORSView.SUBJECT_REPORT_VIEW;
	}

	@Override
	public String getCompiledReportKey() {
		return "SUBJECT_LIST_COMPILED_REPORT";
	}

}
