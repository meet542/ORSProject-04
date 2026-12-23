package in.co.rays.proj4.controller;

import java.io.IOException;

import in.co.rays.proj4.bean.UserBean;
import in.co.rays.proj4.model.UserModel;
import in.co.rays.proj4.util.DataUtility;
import in.co.rays.proj4.util.DataValidator;
import in.co.rays.proj4.util.ServletUtility;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/ctl/ChangePasswordCtl")
public class ChangePasswordCtl extends BaseCtl<UserBean, UserModel>{
	
	@Override
	protected boolean validate(HttpServletRequest request) {
		boolean pass = true;
		
		if(DataValidator.isNull(request.getParameter("login"))) {
			request.setAttribute("login", "❌ Login is Required");
			pass = false;
		} else if(!DataValidator.isEmail(request.getParameter("login"))) {
			request.setAttribute("login", "❌ Invalid email formate");
			pass = false;
		}
		if(DataValidator.isNull(request.getParameter("oldPassword"))) {
			request.setAttribute("oldPassword", "❌ Old Password is Required");
			pass = false;
		}
		if(DataValidator.isNull(request.getParameter("newPassword"))) {
			request.setAttribute("newPassword", "❌ new Password is Required");
			pass = false;
		}
		
		return pass;
	}
	
	@Override
	protected UserBean populateBean(HttpServletRequest request) {
		UserBean bean = new UserBean();
		bean.setLogin(DataUtility.getString(request.getParameter("login")));
		return bean;
	}
	
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		UserModel model = new UserModel();
		UserBean bean = populateBean(request);
		
		String oldPassword = request.getParameter("oldPassword");
		String newPassword = request.getParameter("newPassword");
		
		bean = model.changePassword(bean.getLogin(), oldPassword, newPassword);
		
		if(bean!=null) {
			ServletUtility.setSuccessMessage("Password changed successfully, check your mail.", request);;
		}else {
			ServletUtility.setErrorMessage("Something wemt wrong please verify your email again.", request);
		}
		
		ServletUtility.forward(getView(), request, response);
	}
	

	@Override
	public String getView() {
		
		return ORSView.CHANGE_PASSWORD_VIEW;
	}

	@Override
	public UserModel getModel() {
		return new UserModel();
	}
	
	

}
