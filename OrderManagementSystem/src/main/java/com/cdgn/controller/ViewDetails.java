package com.cdgn.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.cdgn.dao.CustomerDao;
import com.cdgn.model.OrderDetails;

@WebServlet("/viewDetails")
public class ViewDetails extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        CustomerDao dao = null;
        try {
            dao = new CustomerDao();
            List<OrderDetails> list = dao.getAllOrderDetails();
            
          //  list.forEach(emp->System.out.println(emp));
            dao.commit(); // closes connection
            req.setAttribute("list", list);
            req.getRequestDispatcher("viewdetails.jsp").forward(req, resp);
        } catch (Exception e) {
            if (dao != null) dao.rollback();
            throw new ServletException(e);
        }
    }
}
