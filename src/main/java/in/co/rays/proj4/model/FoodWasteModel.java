package in.co.rays.proj4.model;

import java.sql.Connection;
import java.sql.PreparedStatement;

import in.co.rays.proj4.bean.FoodWasteBean;
import in.co.rays.proj4.util.JDBCDataSource;

public class FoodWasteModel extends BaseModel<FoodWasteBean> {

	@Override
	public long add(FoodWasteBean bean) {

		Connection conn = null;

		try {

			conn = JDBCDataSource.getConnection();
			conn.setAutoCommit(false);

			PreparedStatement prestmt = conn.prepareStatement("insert into " + getTable() + " values(?,?,?,?,?,?)");

			prestmt.setLong(1, bean.getId());
			prestmt.setString(2, bean.getFoodName());
			prestmt.setDouble(3, bean.getQuantityKg());
			prestmt.setString(4, bean.getPickUpLocation());
			prestmt.setDate(5, new java.sql.Date(bean.getExpiryTime().getTime()));
			prestmt.setString(6, bean.getDonationStatus());

			prestmt.executeUpdate();
			conn.commit();

		} catch (Exception e) {
			e.printStackTrace();
			JDBCDataSource.trnRollBack(conn);
		} finally {
			JDBCDataSource.closeConnection(conn);
		}

		return bean.getId();

	}

	public void update(FoodWasteBean bean) {

		Connection conn = null;

		try {

			conn = JDBCDataSource.getConnection();
			conn.setAutoCommit(false);

			PreparedStatement prestmt = conn.prepareStatement(
					"update " + getTable() + " set foodName = ?, quantityKg = ?, pickUpLocation = ?, expiryTime = ?, donationStatus = ? where id = ?");

			prestmt.setString(1, bean.getFoodName());
			prestmt.setDouble(2, bean.getQuantityKg());
			prestmt.setString(3, bean.getPickUpLocation());
			prestmt.setDate(4, new java.sql.Date(bean.getExpiryTime().getTime()));
			prestmt.setString(5, bean.getDonationStatus());
			prestmt.setLong(6, bean.getId());

			prestmt.executeUpdate();
			conn.commit();

		} catch (Exception e) {
			e.printStackTrace();
			JDBCDataSource.trnRollBack(conn);
		} finally {
			JDBCDataSource.closeConnection(conn);
		}

	}

	public void delete(long id) {

		Connection conn = null;

		try {

			conn = JDBCDataSource.getConnection();
			conn.setAutoCommit(false);
			PreparedStatement prestmt = conn.prepareStatement("delete from " + getTable() + " where id = ?");
			prestmt.setLong(1, id);

			int i = prestmt.executeUpdate();
			conn.commit();
			System.out.println("record deleted at: " + i);

		} catch (Exception e) {
			e.printStackTrace();
			JDBCDataSource.trnRollBack(conn);
		} finally {
			JDBCDataSource.closeConnection(conn);
		}
	}

	@Override
	public String getWhereClause(FoodWasteBean bean) {
		StringBuffer sql = new StringBuffer("");

		if (bean != null) {

			if (bean.getId() > 0) {
				sql.append(" and id = " + bean.getId());
			}

			if (bean.getFoodName() != null && bean.getFoodName().length() > 0) {
				sql.append(" and foodName like '" + bean.getFoodName() + "%'");
			}

			if (bean.getQuantityKg() > 0) {
				sql.append(" and quantityKg = " + bean.getQuantityKg());
			}

			if (bean.getPickUpLocation() != null && bean.getPickUpLocation().length() > 0) {
				sql.append(" and pickupLocation like '" + bean.getPickUpLocation() + "%'");
			}

			if (bean.getDonationStatus() != null && bean.getDonationStatus().length() > 0) {
				sql.append(" and doanationStatus like '" + bean.getDonationStatus() + "%'");
			}

		}

		return sql.toString();
	}

	@Override
	public String getTable() {
		return "FoodWasteModule";
	}

	@Override
	public FoodWasteBean getBean() {

		return new FoodWasteBean();
	}

}