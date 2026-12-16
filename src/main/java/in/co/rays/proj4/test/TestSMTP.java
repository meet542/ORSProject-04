package in.co.rays.proj4.test;

import java.util.HashMap;

import in.co.rays.proj4.util.EmailBuilder;
import in.co.rays.proj4.util.EmailMessage;
import in.co.rays.proj4.util.EmailUtility;

public class TestSMTP {

	public static void main(String[] args) {

//		testUserRegistrationMail();
//		testForgetPasswordMessage();
		testChangePasswordMessage();

	}

	private static void testUserRegistrationMail() {

		HashMap<String, String> map = new HashMap<String, String>();

//		map.put("login", "porwallakhan369@gmail.com");
		map.put("login", "meetrambadia@gmail.com");
		map.put("password", "pass123");

		String registerMsg = EmailBuilder.getUserRegistrationMessage(map);
		EmailMessage msg = new EmailMessage();

		msg.setTo(map.get("login"));
		msg.setSubject("user registration successfully");
		msg.setMessageType(EmailMessage.HTML_MSG);
		msg.setMessage(registerMsg);

		System.out.println(msg);

		EmailUtility.sendMail(msg);

		System.out.println("mail send successfully");

	}

	private static void testForgetPasswordMessage() {
		HashMap<String, String> map = new HashMap<String, String>();

		map.put("firstName", "Meet");
		map.put("lastName", "Rambadia");
		map.put("login", "meetrambadia@gmail.com");
		map.put("password", "pass123");

		String registerMsg = EmailBuilder.getForgetPasswordMessage(map);
		EmailMessage msg = new EmailMessage();

		msg.setTo(map.get("login"));
		msg.setSubject("user registration successfully");
		msg.setMessageType(EmailMessage.HTML_MSG);
		msg.setMessage(registerMsg);

		System.out.println(msg);

		EmailUtility.sendMail(msg);

		System.out.println("mail send successfully");

	}
	
	private static void testChangePasswordMessage() {
		
		HashMap<String, String> map = new HashMap<String, String>();

		map.put("firstName", "Meet");
		map.put("lastName", "Rambadia");
		map.put("login", "meetrambadia@gmail.com");
		map.put("password", "pass123");

		String registerMsg = EmailBuilder.getChangePasswordMessage(map);
		EmailMessage msg = new EmailMessage();

		msg.setTo(map.get("login"));
		msg.setSubject("user registration successfully");
		msg.setMessageType(EmailMessage.HTML_MSG);
		msg.setMessage(registerMsg);

		System.out.println(msg);

		EmailUtility.sendMail(msg);

		System.out.println("mail send successfully");
		
	}

}
