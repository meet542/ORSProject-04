package in.co.rays.proj4.controller;

import java.io.File;
import java.io.IOException;

import in.co.rays.proj4.bean.UserBean;
import in.co.rays.proj4.model.UserModel;
import in.co.rays.proj4.util.DataUtility;
import in.co.rays.proj4.util.DataValidator;
import in.co.rays.proj4.util.PropertyReader;
import in.co.rays.proj4.util.ServletUtility;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/ctl/uploadPhotoCtl")
@MultipartConfig
public class UploadPhotoCtl extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		super.service(request, response);
	}
	
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}
	
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		long id = DataUtility.getLong(request.getParameter("id"));
		UserModel model = new UserModel();
		UserBean bean = model.findByPk(id);
		ServletUtility.setBean(bean, request);
		
		Part part = request.getPart("photo");

		if (part == null || part.getSize() == 0) {
			ServletUtility.setErrorMessage("Photo is required", request);
			ServletUtility.forward(getView(), request, response);
			return;
		}
		
		String fileName = part.getSubmittedFileName();
		
		System.out.println("image name: " + fileName);

		String photoPath = PropertyReader.getValue("photoPath");

		System.out.println("folder path: " + photoPath);
		
		File folder = new File(photoPath);
		
		if (!folder.exists()) {
			folder.mkdirs();
		}
		
		File destFile = new File(folder, fileName);
		
	}
	
	public String getView() {
		return ORSView.USER_VIEW;
	}

	
}
