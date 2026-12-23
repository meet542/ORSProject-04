package in.co.rays.proj4.test;

import org.apache.log4j.Logger;

public class TestLog4J {

	public static void main(String[] args) {

		Logger log = Logger.getLogger(TestLog4J.class);

		log.debug("debug message..");
		log.info("info message..");
		log.warn("warn message..");
		log.error("error message..");
		log.fatal("fatal message..");

	}

}
