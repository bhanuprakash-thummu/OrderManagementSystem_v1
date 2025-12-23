package com.cdgn.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cdgn.dao.CustomerDao;
import com.cdgn.model.Customer;

@WebServlet("/saveemployeee")
public class SaveEmployee extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
	        throws ServletException, IOException {

		Customer cus = new Customer();
		cus.setName(request.getParameter("name"));
		cus.setNumber(request.getParameter("mobile"));
		cus.setEmail(request.getParameter("email"));

		try {
			CustomerDao dao = new CustomerDao();

			// NOW saveEmployee returns customer_id
			int customerId = dao.saveEmployee(cus);

			if (customerId > 0) {

				// save customerId in session for checkout
				request.getSession().setAttribute("customerId", customerId);

				dao.commit();

				request.setAttribute("status", "Your data is saved");
				RequestDispatcher rd = request.getRequestDispatcher("home.jsp");
				rd.forward(request, response);

			} else {
				dao.rollback();
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
