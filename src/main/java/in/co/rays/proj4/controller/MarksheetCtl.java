package in.co.rays.proj4.controller;

import java.util.List;

import in.co.rays.proj4.bean.MarksheetBean;
import in.co.rays.proj4.bean.StudentBean;
import in.co.rays.proj4.model.MarksheetModel;
import in.co.rays.proj4.model.StudentModel;
import in.co.rays.proj4.util.DataUtility;
import in.co.rays.proj4.util.DataValidator;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;

@WebServlet("/ctl/MarksheetCtl")
public class MarksheetCtl extends BaseCtl<MarksheetBean, MarksheetModel> {

	@Override
	protected void preload(HttpServletRequest request) {

		StudentModel model = new StudentModel();

		List<StudentBean> studentList = model.search(null, 0, 0);

		request.setAttribute("studentList", studentList);

	}

	@Override
	protected boolean validate(HttpServletRequest request) {

		boolean pass = true;
		
		if (DataValidator.isNull(request.getParameter("studentId"))) {
			request.setAttribute("studentId", "Student Name is require");
			pass = false;
		}

		if (DataValidator.isNull(request.getParameter("rollNo"))) {
			request.setAttribute("rollNo", "Roll Number is required");
			pass = false;
		}

		if (DataValidator.isNull(request.getParameter("physics"))) {
			request.setAttribute("physics", "Physics marks are required");
			pass = false;
		}else if(!DataValidator.isInteger(request.getParameter("physics"))){
			request.setAttribute("physics", "Physics marks must be an integer");
			pass = false;
		}else if(!DataValidator.isValidMarks(request.getParameter("physics"))) {
			request.setAttribute("physics","Physics marks should be between 0 and 100");
			pass = false;
		}

		if (DataValidator.isNull(request.getParameter("chemistry"))) {
			request.setAttribute("chemistry", "Chemistry marks are required");
			pass = false;
		}else if(!DataValidator.isInteger(request.getParameter("chemistry"))){
			request.setAttribute("chemistry", "Chemistry marks must be an integer");
			pass = false;
		}else if(!DataValidator.isValidMarks(request.getParameter("chemistry"))) {
			request.setAttribute("chemistry","Chemistry marks should be between 0 and 100");
			pass = false;
		}

		if (DataValidator.isNull(request.getParameter("maths"))) {
			request.setAttribute("maths", "Maths marks are required");
			pass = false;
		}else if(!DataValidator.isInteger(request.getParameter("maths"))){
			request.setAttribute("maths", "Maths marks must be an integer");
			pass = false;
		}else if(!DataValidator.isValidMarks(request.getParameter("maths"))) {
			request.setAttribute("maths","Maths marks should be between 0 and 100");
			pass = false;
		}

		return pass;
	}

	@Override
	protected MarksheetBean populateBean(HttpServletRequest request) {

		MarksheetBean bean = new MarksheetBean();

		bean.setId(DataUtility.getLong(request.getParameter("id")));
		
		bean.setRollNo(DataUtility.getString(request.getParameter("rollNo")));
		
		bean.setStudentId(DataUtility.getLong(request.getParameter("studentId")));
		
		bean.setName(DataUtility.getString(request.getParameter("name")));
		
		bean.setPhysics(DataUtility.getInt(request.getParameter("physics")));
		
		bean.setChemistry(DataUtility.getInt(request.getParameter("chemistry")));
		
		bean.setMaths(DataUtility.getInt(request.getParameter("maths")));

		populateDTO(bean, request);

		return bean;
	}

	@Override
	public String getView() {
		return ORSView.MARKSHEET_VIEW;
	}

	@Override
	public MarksheetModel getModel() {
		return new MarksheetModel();
	}

}
