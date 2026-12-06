//package Servlet;
//import java.io.IOException;
//import java.sql.SQLException;
//
//import Dao.BloodDonorDao;
//import Pojo.BloodDonorPojo;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//
//public class DonorServlet extends HttpServlet {
//
//	@Override
//	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//			throws ServletException, IOException {
//
//		String name = req.getParameter("name");
//		String bloodType = req.getParameter("blood_type");
//		String city = req.getParameter("city");
//		String contact = req.getParameter("contact");
//		int bloodUnits = Integer.parseInt(req.getParameter("blood_units"));
//
//		BloodDonorPojo donor = new BloodDonorPojo();
//
//		donor.setName(name);
//		donor.setBloodType(bloodType);
//		donor.setCity(city);
//		donor.setContact(contact);
//		donor.setBloodUnits(bloodUnits);
//
////		try {
////
////			boolean result = BloodDonorDao.addDonor(donor);
////
////			if (result) {
////				req.setAttribute("status", "success");
////			} else {
////				req.setAttribute("status", "failed");
////			}
////
////		} catch (SQLException e) {
////
////			e.printStackTrace();
////			req.setAttribute("status", "failed");
////			System.out.println("error message"+e.getMessage());
////		}
////
////		req.getRequestDispatcher("/jsp/Donor_Regesiter.jsp").forward(req, resp);
////	}
////		
//		try {
//
//		    System.out.println("===== DONOR SERVLET =====");
//		    System.out.println("name = " + name);
//		    System.out.println("bloodType = " + bloodType);
//		    System.out.println("city = " + city);
//		    System.out.println("contact = " + contact);
//		    System.out.println("bloodUnits = " + bloodUnits);
//
//		    boolean result = BloodDonorDao.addDonor(donor);
//
//		    System.out.println("DAO RESULT = " + result);
//
//		    if (result) {
//		        req.setAttribute("status", "success");
//		        req.setAttribute("error", "INSERT SUCCESS");
//		    } else {
//		        req.setAttribute("status", "failed");
//		        req.setAttribute("error", "DAO returned false");
//		    }
//
//		} catch (SQLException e) {
//
//		    e.printStackTrace();
//
//		    req.setAttribute("status", "failed");
//		    req.setAttribute("error", e.toString());
//		}
//
//	@Override
//	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
//			throws ServletException, IOException {
//
//		doPost(req, resp);
//	}
//}


package Servlet;

import java.io.IOException;
import java.sql.SQLException;

import Dao.BloodDonorDao;
import Pojo.BloodDonorPojo;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DonorServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String bloodType = req.getParameter("blood_type");
        String city = req.getParameter("city");
        String contact = req.getParameter("contact");
        int bloodUnits = Integer.parseInt(req.getParameter("blood_units"));

        BloodDonorPojo donor = new BloodDonorPojo();

        donor.setName(name);
        donor.setBloodType(bloodType);
        donor.setCity(city);
        donor.setContact(contact);
        donor.setBloodUnits(bloodUnits);

        try {

            boolean result = BloodDonorDao.addDonor(donor);

            if (result) {
                req.setAttribute("status", "success");
            } else {
                req.setAttribute("status", "failed");
            }

        } catch (SQLException e) {

            e.printStackTrace();
            req.setAttribute("status", "failed");
            req.setAttribute("error", e.getMessage());
        }

        req.getRequestDispatcher("/jsp/donor_register.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        doPost(req, resp);
    }
}