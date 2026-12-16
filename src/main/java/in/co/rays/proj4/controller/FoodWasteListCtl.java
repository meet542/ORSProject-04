package in.co.rays.proj4.controller;

import in.co.rays.proj4.bean.FoodWasteBean;
import in.co.rays.proj4.model.FoodWasteModel;
import in.co.rays.proj4.util.DataUtility;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;

@WebServlet("/ctl/FoodWasteListCtl")
public class FoodWasteListCtl extends BaseListCtl<FoodWasteBean, FoodWasteModel>{
	
	@Override
	protected FoodWasteBean populateBean(HttpServletRequest request) {

		FoodWasteBean bean = new FoodWasteBean();

		bean.setId(DataUtility.getLong(request.getParameter("id")));
		bean.setFoodName(DataUtility.getString(request.getParameter("foodName")));
		bean.setQuantityKg(DataUtility.getLong(request.getParameter("quantityKg")));
		bean.setPickUpLocation(DataUtility.getString(request.getParameter("pickupLocation")));
		bean.setExpiryTime(DataUtility.getDate(request.getParameter("expiryTime")));
		bean.setDonationStatus(DataUtility.getString(request.getParameter("donationStatus")));

		populateDTO(bean, request);

		return bean;
	}

	@Override
	public String getView() {
		return ORSView.FOOD_WASTE_LIST_VIEW;
	}

	@Override
	public FoodWasteModel getModel() {
		return new FoodWasteModel();
	}

}
