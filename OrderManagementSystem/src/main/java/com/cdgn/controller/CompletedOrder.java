package com.cdgn.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cdgn.dao.CustomerDao;


@WebServlet("/completedOrder")
public class CompletedOrder extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		

	    String id = req.getParameter("orderId");

	    if (id == null || id.trim().isEmpty()) {
	        resp.sendRedirect("viewdetails.jsp?error=missingId");
	        return;
	    }

	    try {
	        int orderId = Integer.parseInt(id);

	        CustomerDao dao = new CustomerDao();
	        boolean deleted = dao.deleteOrder(orderId);

	        if (deleted) {
	            dao.commit();
	            req.setAttribute("msg", "Collect Your Order");
	            req.setAttribute("orderId",orderId);
	            req.getRequestDispatcher("collectOrder.jsp").forward(req, resp);
	        } else {
	            dao.rollback();
	            resp.sendRedirect("viewdetails.jsp?error=notDeleted");
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	}
}
