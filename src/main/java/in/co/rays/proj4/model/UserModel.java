package in.co.rays.proj4.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.HashMap;

import org.apache.log4j.Logger;

import in.co.rays.proj4.bean.UserBean;
import in.co.rays.proj4.exception.ApplicationException;
import in.co.rays.proj4.exception.DuplicateRecordException;
import in.co.rays.proj4.util.EmailBuilder;
import in.co.rays.proj4.util.EmailMessage;
import in.co.rays.proj4.util.EmailUtility;
import in.co.rays.proj4.util.JDBCDataSource;

public class UserModel extends BaseModel<UserBean> {

	private static final Logger log = Logger.getLogger(UserModel.class);

	@Override
	public long add(UserBean bean) throws ApplicationException, DuplicateRecordException {

		log.debug("UserModel add method started");

		UserBean existBean = findByLogin(bean.getLogin());

		if (existBean != null) {
			log.warn("User already exists with login: " + bean.getLogin());
			throw new DuplicateRecordException("login email already exist");
		}

		Connection conn = null;
		long pk = nextPk();

		try {

			conn = JDBCDataSource.getConnection();
			conn.setAutoCommit(false);

			log.debug("Database connection established for adding user");

			PreparedStatement prestmt = conn
					.prepareStatement("insert into " + getTable() + " values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");

			prestmt.setLong(1, pk);
			prestmt.setString(2, bean.getFirstName());
			prestmt.setString(3, bean.getLastName());
			prestmt.setString(4, bean.getLogin());
			prestmt.setString(5, bean.getPassword());
			prestmt.setDate(6, new java.sql.Date(bean.getDob().getTime()));
			prestmt.setString(7, bean.getMobileNo());
			prestmt.setLong(8, bean.getRoleId());
			prestmt.setInt(9, bean.getUnsuccessfulLogin());
			prestmt.setString(10, bean.getGender());
			prestmt.setTimestamp(11, bean.getLastLogin());
			prestmt.setString(12, bean.getUserLock());
			prestmt.setString(13, bean.getRegisteredIp());
			prestmt.setString(14, bean.getLastLoginIp());
			prestmt.setString(15, bean.getCreatedBy());
			prestmt.setString(16, bean.getModifiedBy());
			prestmt.setTimestamp(17, bean.getCreatedDatetime());
			prestmt.setTimestamp(18, bean.getModifiedDatetime());
			prestmt.setString(19, bean.getPhoto());

			prestmt.executeUpdate();
			conn.commit();

			log.info("User successfully added with ID: " + pk);

		} catch (Exception e) {
			log.error("Error occurred while adding user", e);
			e.printStackTrace();
			JDBCDataSource.trnRollBack(conn);
		} finally {
			JDBCDataSource.closeConnection(conn);
			log.debug("Database connection closed after add operation");
		}

		return pk;
	}

	@Override
	public void update(UserBean bean) throws ApplicationException, DuplicateRecordException {

		log.debug("UserModel update method started");

		UserBean existBean = findByLogin(bean.getLogin());

		if (existBean != null && existBean.getId() != bean.getId()) {
			log.warn("Duplicate login found during user update: " + bean.getLogin());
			throw new DuplicateRecordException("login email already exist");
		}

		Connection conn = null;

		try {

			conn = JDBCDataSource.getConnection();
			conn.setAutoCommit(false);

			log.debug("Database connection established for updating user");

			PreparedStatement prestmt = conn.prepareStatement("update " + getTable()
					+ " set first_name = ?, last_name = ?, login = ?, password = ?, dob = ?, mobile_no = ?, role_id = ?, gender = ?, modified_by = ?, modified_datetime = ? where id = ?");

			prestmt.setString(1, bean.getFirstName());
			prestmt.setString(2, bean.getLastName());
			prestmt.setString(3, bean.getLogin());
			prestmt.setString(4, bean.getPassword());
			prestmt.setDate(5, new java.sql.Date(bean.getDob().getTime()));
			prestmt.setString(6, bean.getMobileNo());
			prestmt.setLong(7, bean.getRoleId());
			prestmt.setString(8, bean.getGender());
			prestmt.setString(9, bean.getModifiedBy());
			prestmt.setTimestamp(10, bean.getModifiedDatetime());
			prestmt.setLong(11, bean.getId());

			prestmt.executeUpdate();
			conn.commit();

			log.info("User successfully updated with ID: " + bean.getId());

		} catch (Exception e) {
			log.error("Error occurred while updating user", e);
			e.printStackTrace();
			JDBCDataSource.trnRollBack(conn);
		} finally {
			JDBCDataSource.closeConnection(conn);
			log.debug("Database connection closed after update operation");
		}
	}

	public UserBean findByLogin(String login) {

		log.debug("UserModel findByLogin method started");

		UserBean bean = findByUniqueColumn("login", login);

		if (bean != null) {
			log.info("User found with login: " + login);
		} else {
			log.warn("User not found with login: " + login);
		}

		return bean;
	}

	@Override
	public String getWhereClause(UserBean bean) {

		log.debug("UserModel getWhereClause method started");

		StringBuffer sql = new StringBuffer();

		if (bean != null) {
			if (bean.getId() > 0) {
				sql.append(" AND id = " + bean.getId());
			}
			if (bean.getFirstName() != null && bean.getFirstName().length() > 0) {
				sql.append(" and first_name like '" + bean.getFirstName() + "%'");
			}
			if (bean.getLastName() != null && bean.getLastName().length() > 0) {
				sql.append(" and last_name like '" + bean.getLastName() + "%'");
			}
			if (bean.getLogin() != null && bean.getLogin().length() > 0) {
				sql.append(" and login like '" + bean.getLogin() + "%'");
			}
			if (bean.getPassword() != null && bean.getPassword().length() > 0) {
				sql.append(" and password like '" + bean.getPassword() + "%'");
			}
			if (bean.getDob() != null && bean.getDob().getDate() > 0) {
				sql.append(" and dob = '" + new java.sql.Date(bean.getDob().getTime()) + "'");
			}
			if (bean.getMobileNo() != null && bean.getMobileNo().length() > 0) {
				sql.append(" and mobile_no = " + bean.getMobileNo());
			}
			if (bean.getRoleId() > 0) {
				sql.append(" and role_id = " + bean.getRoleId());
			}
			if (bean.getUnsuccessfulLogin() > 0) {
				sql.append(" and unsuccessful_login = " + bean.getUnsuccessfulLogin());
			}
			if (bean.getGender() != null && bean.getGender().length() > 0) {
				sql.append(" and gender like '" + bean.getGender() + "%'");
			}
			if (bean.getLastLogin() != null && bean.getLastLogin().getTime() > 0) {
				sql.append(" and last_login = " + bean.getLastLogin());
			}
			if (bean.getRegisteredIp() != null && bean.getRegisteredIp().length() > 0) {
				sql.append(" and registered_ip like '" + bean.getRegisteredIp() + "%'");
			}
			if (bean.getLastLoginIp() != null && bean.getLastLoginIp().length() > 0) {
				sql.append(" and last_login_ip like '" + bean.getLastLoginIp() + "%'");
			}
		}

		log.debug("User search condition generated successfully");

		return sql.toString();
	}

	public UserBean authenticate(String login, String password) {

		log.debug("UserModel authenticate method started");

		UserBean bean = findByLogin(login);

		if (bean != null && bean.getPassword().equals(password)) {
			log.info("User authentication successful");
			return bean;
		}

		log.warn("User authentication failed");

		return null;
	}

	public void uploadPhoto(long id, String photo) throws ApplicationException {

		log.debug("UserModel uploadPhoto method started");

		Connection conn = null;

		try {
			conn = JDBCDataSource.getConnection();
			conn.setAutoCommit(false);

			PreparedStatement prestmt = conn.prepareStatement("update st_user set photo = ? where id = ?");

			prestmt.setString(1, photo);
			prestmt.setLong(2, id);

			prestmt.executeUpdate();
			conn.commit();

			log.info("User photo uploaded successfully for ID: " + id);

		} catch (Exception e) {
			log.error("Error occurred while uploading user photo", e);
			JDBCDataSource.trnRollBack(conn);
			JDBCDataSource.closeConnection(conn);
		}
	}

	public long register(UserBean bean) {

		log.debug("UserModel register method started");

		long i = add(bean);

		HashMap<String, String> map = new HashMap<String, String>();
		EmailMessage msg = new EmailMessage();

		map.put("login", bean.getLogin());
		map.put("password", bean.getPassword());

		msg.setTo(bean.getLogin());
		msg.setSubject("User Registration");
		msg.setMessage(EmailBuilder.getUserRegistrationMessage(map));
		msg.setMessageType(EmailMessage.HTML_MSG);

		EmailUtility.sendMail(msg);

		log.info("User registration email sent successfully");

		return i;
	}

	public UserBean forgetPassword(String login) {

		log.debug("UserModel forgetPassword method started");

		UserBean bean = findByLogin(login);

		System.out.println("bean: " + bean.getFirstName());

		HashMap<String, String> map = new HashMap<String, String>();
		EmailMessage msg = new EmailMessage();

		if (bean != null) {

			map.put("login", bean.getLogin());
			map.put("password", bean.getPassword());
			map.put("firstName", bean.getFirstName());
			map.put("lastName", bean.getLastName());

			msg.setTo(bean.getLogin());
			msg.setSubject("Forget Password");
			msg.setMessage(EmailBuilder.getForgetPasswordMessage(map));
			msg.setMessageType(EmailMessage.HTML_MSG);

			EmailUtility.sendMail(msg);

			log.info("Forgot password email sent successfully");

		} else {
			log.warn("Forgot password request received for non-existing user");
		}

		return bean;
	}

	public UserBean changePassword(String login, String oldPassword, String newPassword) {

		log.debug("UserModel changePassword method started");

		UserBean bean = findByLogin(login);

		HashMap<String, String> map = new HashMap<String, String>();
		EmailMessage msg = new EmailMessage();

		System.out.println("name " + bean.getFirstName());

		if (bean != null && bean.getPassword().equals(oldPassword)) {

			bean.setPassword(newPassword);

			update(bean);

			map.put("login", bean.getLogin());
			map.put("password", bean.getPassword());
			map.put("firstName", bean.getFirstName());
			map.put("lastName", bean.getLastName());

			msg.setTo(bean.getLogin());
			msg.setSubject("Change Password");
			msg.setMessage(EmailBuilder.getChangePasswordMessage(map));
			msg.setMessageType(EmailMessage.HTML_MSG);

			EmailUtility.sendMail(msg);

			log.info("Password changed successfully");

		} else {
			log.warn("Password change failed due to invalid user or old password");
		}

		return bean;
	}

	@Override
	public String getTable() {

		return "st_user";
	}

	@Override
	public UserBean getBean() {

		return new UserBean();
	}

}