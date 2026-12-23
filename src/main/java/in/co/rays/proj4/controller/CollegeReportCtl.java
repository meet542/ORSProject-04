package in.co.rays.proj4.controller;

import java.util.List;

import in.co.rays.proj4.bean.CollegeBean;
import in.co.rays.proj4.model.CollegeModel;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/ctl/CollegeReportCtl")
public class CollegeReportCtl extends BaseReportCtl<CollegeBean> {

	@Override
	public List<CollegeBean> getList() {

		CollegeModel model = new CollegeModel();

		List<CollegeBean> colleges = model.search(null, 0, 0);

		return colleges;
	}

	@Override
	public String getView() {

		return ORSView.COLLEGE_REPORT_VIEW;
	}

	@Override
	public String getCompiledReportKey() {

		return "COLLEGE_LIST_COMPILED_REPORT";
	}

}
