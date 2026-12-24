package in.co.rays.proj4.controller;

import java.io.IOException;

import in.co.rays.proj4.bean.BaseBean;
import in.co.rays.proj4.bean.UserBean;
import in.co.rays.proj4.exception.DuplicateRecordException;
import in.co.rays.proj4.model.BaseModel;
import in.co.rays.proj4.util.DataUtility;
import in.co.rays.proj4.util.DataValidator;
import in.co.rays.proj4.util.MessageSource;
import in.co.rays.proj4.util.ServletUtility;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Base controller class for handling common servlet operations.
 * <p>
 * This class provides common functionality for request processing,
 * data validation, bean population, auditing, and database operations.
 * It serves as a parent class for all controller classes.
 * </p>
 *
 * @param <B> the type of bean extending BaseBean
 * @param <M> the type of model extending BaseModel
 *
 * @author Meet
 * @version 1.0
 */
public abstract class BaseCtl<B extends BaseBean, M extends BaseModel> extends HttpServlet {

	public static final String OP_SAVE = "Save";
	public static final String OP_UPDATE = "Update";
	public static final String OP_CANCEL = "Cancel";
	public static final String OP_DELETE = "Delete";
	public static final String OP_LIST = "List";
	public static final String OP_SEARCH = "Search";
	public static final String OP_VIEW = "View";
	public static final String OP_NEXT = "Next";
	public static final String OP_PREVIOUS = "Previous";
	public static final String OP_NEW = "New";
	public static final String OP_GO = "Go";
	public static final String OP_BACK = "Back";
	public static final String OP_LOG_OUT = "Logout";

	public static final String HAS_ERROR = "haserror";
	public static final String MESSAGE = "message";

	public static final String MSG_SUCCESS = "success";
	public static final String MSG_ERROR = "error";

	/**
	 * Validates the input data submitted by the user.
	 *
	 * @param request HttpServletRequest containing form data
	 * @return true if validation is successful, otherwise false
	 */
	// validate method used to check input data enter by user
	protected boolean validate(HttpServletRequest request) {
		return true;
	}

	/**
	 * Preloads required data before processing the request.
	 * <p>
	 * This method is generally used to populate dropdown lists
	 * and other components on the view page.
	 * </p>
	 *
	 * @param request HttpServletRequest used to store preloaded data
	 */
	// data loaded at the time of HTML page loaded in drop-down list
	protected void preload(HttpServletRequest request) {
	}

	/**
	 * Populates a bean object with data received from the view.
	 *
	 * @param request HttpServletRequest containing form parameters
	 * @return populated bean object
	 */
	// get data from view using request.getParameter() method and set into bean
	protected B populateBean(HttpServletRequest request) {
		return null;
	}

	/**
	 * Populates the common audit fields of the bean object.
	 * <p>
	 * Sets createdBy, modifiedBy, createdDatetime and modifiedDatetime
	 * using request parameters, session data and the current timestamp.
	 * </p>
	 *
	 * @param dto BaseBean object to be populated
	 * @param request HttpServletRequest containing request and session data
	 * @return populated BaseBean object
	 */
	// populateDTO method use to set createdBy, modifiedBy, createdDateTime and
	// modifiedDateTime into bean
	protected BaseBean populateDTO(BaseBean dto, HttpServletRequest request) {

		String createdBy = request.getParameter("createdBy");
		String modifiedBy = null;
		UserBean userbean = (UserBean) request.getSession().getAttribute("user");

		if (userbean == null) {
			createdBy = "root";
			modifiedBy = "root";
		} else {
			modifiedBy = userbean.getLogin();
			// If record is created first time
			if ("null".equalsIgnoreCase(createdBy) || DataValidator.isNull(createdBy)) {
				createdBy = modifiedBy;
			}
		}
		dto.setCreatedBy(createdBy);
		dto.setModifiedBy(modifiedBy);
		long cdt = DataUtility.getLong(request.getParameter("createdDatetime"));
		if (cdt > 0) {
			dto.setCreatedDatetime(DataUtility.getTimestamp(cdt));
		} else {
			dto.setCreatedDatetime(DataUtility.getCurrentTimestamp());
		}
		dto.setModifiedDatetime(DataUtility.getCurrentTimestamp());
		return dto;
	}

	/**
	 * Handles HTTP GET requests.
	 * <p>
	 * Retrieves a record using its primary key if the ID is
	 * greater than zero and forwards the request to the view.
	 * </p>
	 *
	 * @param request HttpServletRequest containing request parameters
	 * @param response HttpServletResponse used to send the response
	 * @throws ServletException if a servlet-related error occurs
	 * @throws IOException if an input/output error occurs
	 */
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		long id = DataUtility.getLong(request.getParameter("id"));
		System.out.println("DoGet Id: " + id);
		M model = getModel();

		if (id > 0) {
			BaseBean bean = model.findByPk(id);
			ServletUtility.setBean(bean, request);
		}

		ServletUtility.forward(getView(), request, response);

	}

	/**
	 * Handles HTTP POST requests.
	 * <p>
	 * Populates the bean from the submitted form and performs
	 * either an insert or update operation based on the bean ID.
	 * Displays a success or duplicate record error message.
	 * </p>
	 *
	 * @param request HttpServletRequest containing submitted form data
	 * @param response HttpServletResponse used to send the response
	 * @throws ServletException if a servlet-related error occurs
	 * @throws IOException if an input/output error occurs
	 */
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		B bean = populateBean(request);
		System.out.println("Id:" + bean.getId());
		M model = getModel();

		try {

			if (bean.getId() > 0) {
				model.update(bean);
				ServletUtility.setSuccessMessage("Data successfully updated 🥳", request);
			} else {
				model.add(bean);
				ServletUtility.setSuccessMessage("Data successfully saved 🥳", request);
			}
		} catch (DuplicateRecordException e) {
			ServletUtility.setErrorMessage("Record already exist 🥲", request);
		}
		ServletUtility.setBean(bean, request);
		ServletUtility.forward(getView(), request, response);

//		String op = DataUtility.getString(request.getParameter("operation"));
//
//		long id = DataUtility.getLong(request.getParameter("id"));
//
//		B bean = populateBean(request);
//
//		if (id > 0) {
//			getModel().update(bean);
//			ServletUtility.setSuccessMessage("Data successfully updated 🥳", request);
//		} else {
//			long pk = getModel().add(bean);
//			ServletUtility.setSuccessMessage("Data successfully saved 🥳", request);
//			bean.setId(pk);
//		}
//		ServletUtility.setBean(bean, request);
//		ServletUtility.forward(getView(), request, response);
	}

	/**
	 * Handles incoming HTTP requests.
	 * <p>
	 * Preloads required data and validates POST requests.
	 * If validation fails, the request is forwarded to the view.
	 * Otherwise, the request is processed by the parent service method.
	 * </p>
	 *
	 * @param request HttpServletRequest containing request data
	 * @param response HttpServletResponse used to send the response
	 * @throws ServletException if a servlet-related error occurs
	 * @throws IOException if an input/output error occurs
	 */
	@Override
	protected void service(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		System.out.println("service method");

		preload(request);
		getMessageSource(request);

		if (request.getMethod().equals("POST") && !validate(request)) {
			ServletUtility.forward(getView(), request, response);
			return;
		}

		super.service(request, response);
	}

	/**
	 * Returns the view path associated with the controller.
	 *
	 * @return path of the view page
	 */
	public abstract String getView();

	/**
	 * Returns the model object associated with the controller.
	 *
	 * @return model object
	 */
	public abstract M getModel();
	
	public MessageSource getMessageSource(HttpServletRequest request) {

		// MessageSource messagesource = (MessageSource)
		// request.getServletContext().getAttribute("messagesource");
		MessageSource messagesource = MessageSource.getInstance();
		return messagesource;
	}

}