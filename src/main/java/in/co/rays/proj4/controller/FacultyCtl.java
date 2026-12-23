package in.co.rays.proj4.controller;

import java.util.List;

import in.co.rays.proj4.bean.CollegeBean;
import in.co.rays.proj4.bean.FacultyBean;
import in.co.rays.proj4.model.CollegeModel;
import in.co.rays.proj4.model.FacultyModel;
import in.co.rays.proj4.util.DataUtility;
import in.co.rays.proj4.util.DataValidator;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;

@WebServlet("/ctl/FacultyCtl")
public class FacultyCtl extends BaseCtl<FacultyBean, FacultyModel>{
	
	@Override
	protected void preload(HttpServletRequest request) {
		
		CollegeModel model = new CollegeModel();
		
		List<CollegeBean> list = model.search(null, 0, 0);
		
		request.setAttribute("collegeList", list);
		
	}
	
	@Override
	protected boolean validate(HttpServletRequest request) {
		
		boolean pass = true;
		
		if(DataValidator.isNull(request.getParameter("clgId"))) {
			request.setAttribute("clgId", request);
			pass = false;
		}
		
		if(DataValidator.isNull(request.getParameter("firstName"))) {
			request.setAttribute("firstName", request);
			pass = false;
		}
		
		if(DataValidator.isNull(request.getParameter("lastName"))) {
			request.setAttribute("lastName", request);
			pass = false;
		}
		
		if(DataValidator.isNull(request.getParameter("email"))) {
			request.setAttribute("email", request);
			pass = false;
		}
		
		if(DataValidator.isNull(request.getParameter("mobileNo"))) {
			request.setAttribute("mobileNo", request);
			pass = false;
		}
		
		if(DataValidator.isNull(request.getParameter("address"))) {
			request.setAttribute("address", request);
			pass = false;
		}
		
		if(DataValidator.isNull(request.getParameter("gender"))) {
			request.setAttribute("gender", request);
			pass = false;
		}
		
		if(DataValidator.isNull(request.getParameter("dob"))) {
			request.setAttribute("dob", request);
			pass = false;
		}
		
		return pass;
		
	}
	
	@Override
	protected FacultyBean populateBean(HttpServletRequest request) {
		
		FacultyBean bean = new FacultyBean();
		
		bean.setId(DataUtility.getLong(request.getParameter("id")));
		bean.setCollegeId(DataUtility.getLong(request.getParameter("clgId")));
		bean.setFirstName(DataUtility.getString(request.getParameter("firstName")));
		bean.setLastName(DataUtility.getString(request.getParameter("lastName")));
		bean.setEmail(DataUtility.getString(request.getParameter("email")));
		bean.setMobileNo(DataUtility.getString(request.getParameter("mobileNo")));
		bean.setAddress(DataUtility.getString(request.getParameter("address")));
		bean.setGender(DataUtility.getString(request.getParameter("gender")));
		bean.setDob(DataUtility.getDate(request.getParameter("dob")));
		
		populateDTO(bean, request);
		
		return bean;
	}

	@Override
	public String getView() {
		
		return ORSView.FACULTY_VIEW;
	}

	@Override
	public FacultyModel getModel() {
		
		return new FacultyModel();
	}

}
