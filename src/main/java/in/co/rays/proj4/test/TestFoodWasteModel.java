
package in.co.rays.proj4.test;

import java.util.Date;
import java.util.Iterator;
import java.util.List;

import in.co.rays.proj4.bean.FoodWasteBean;
import in.co.rays.proj4.model.FoodWasteModel;

public class TestFoodWasteModel {

	public static void main(String[] args) {

		//testAdd();
		//testUpdate();
		//testDelete();
		testSearch();
	}

	public static void testAdd() {

		FoodWasteBean bean = new FoodWasteBean();

		bean.setId(3);
		bean.setFoodName("Vegetable Curry");
		bean.setQuantityKg(7);
		bean.setPickUpLocation("Indore");
		bean.setExpiryTime(new Date());
		bean.setDonationStatus("Available");

		FoodWasteModel model = new FoodWasteModel();

		long pk = model.add(bean);

		System.out.println("Data inserted successfully: " + pk);
	}

	public static void testUpdate() {

		FoodWasteBean bean = new FoodWasteBean();

		bean.setId(1);
		bean.setFoodName("Paneer Rice");
		bean.setQuantityKg(3.5);
		bean.setPickUpLocation("Vijay Nagar");
		bean.setExpiryTime(new Date());
		bean.setDonationStatus("Donated");

		FoodWasteModel model = new FoodWasteModel();

		model.update(bean);

		System.out.println("Data updated successfully");
	}

	public static void testDelete() {

		FoodWasteModel model = new FoodWasteModel();

		model.delete(2);

		System.out.println("Data deleted successfully");
	}

	public static void testSearch() {

		FoodWasteBean bean = new FoodWasteBean();

		bean.setFoodName("Vegetable");

		FoodWasteModel model = new FoodWasteModel();

		List list = model.search(bean, 1, 5);

		Iterator it = list.iterator();

		while (it.hasNext()) {

			FoodWasteBean b = (FoodWasteBean) it.next();

			System.out.println("ID: " + b.getId());
			System.out.println("Food Name: " + b.getFoodName());
			System.out.println("Quantity: " + b.getQuantityKg());
			System.out.println("Pickup Location: " + b.getPickUpLocation());
			System.out.println("Expiry Time: " + b.getExpiryTime());
			System.out.println("Donation Status: " + b.getDonationStatus());

		}
	}
}
