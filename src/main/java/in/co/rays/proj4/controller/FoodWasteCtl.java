package in.co.rays.proj4.controller;

import in.co.rays.proj4.bean.FoodWasteBean;
import in.co.rays.proj4.model.FoodWasteModel;
import in.co.rays.proj4.util.DataUtility;
import in.co.rays.proj4.util.DataValidator;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;

@WebServlet("/ctl/FoodWasteCtl")
public class FoodWasteCtl extends BaseCtl<FoodWasteBean, FoodWasteModel> {

	@Override
	protected boolean validate(HttpServletRequest request) {
		boolean pass = true;

		if (DataValidator.isNull(request.getParameter("foodName"))) {
			request.setAttribute("foodName", "foodName is require");
			pass = false;
		}

		if (DataValidator.isNull(request.getParameter("quantityKg"))) {
			request.setAttribute("quantityKg", "quantity is require");
			pass = false;
		}

		if (DataValidator.isNull(request.getParameter("pickupLocation"))) {
			request.setAttribute("pickupLocation", "pickup location is require");
			pass = false;
		}
		if (DataValidator.isNull(request.getParameter("expiryTime"))) {
			request.setAttribute("expiry", "Expiry time is require");
			pass = false;
		}
		if (DataValidator.isNull(request.getParameter("donationStatus"))) {
			request.setAttribute("donationStatus", "Donation Status is require");
			pass = false;
		}

		return pass;
	}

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

		return ORSView.FOOD_WASTE_VIEW;
	}

	@Override
	public FoodWasteModel getModel() {

		return new FoodWasteModel();
	}

}
