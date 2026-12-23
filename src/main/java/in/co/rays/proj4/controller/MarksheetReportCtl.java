package in.co.rays.proj4.controller;

import java.util.List;

import in.co.rays.proj4.bean.MarksheetBean;
import in.co.rays.proj4.model.MarksheetModel;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/ctl/MarksheetReportCtl")
public class MarksheetReportCtl extends BaseReportCtl<MarksheetBean>{

	@Override
	public List<MarksheetBean> getList() {
		
		MarksheetModel model = new MarksheetModel();
		List<MarksheetBean> marksheets = model.search(null, 0, 0);
		
		return marksheets;
	}
	
	@Override
	public String getView() {
		return ORSView.MARKSHEET_REPORT_VIEW;
	}

	@Override
	public String getCompiledReportKey() {
		return "MARKSHEET_LIST_COMPILED_REPORT";
	}

}
