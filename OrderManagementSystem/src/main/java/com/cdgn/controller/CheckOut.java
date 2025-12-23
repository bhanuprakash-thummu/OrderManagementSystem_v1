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
import com.cdgn.model.CartItem;
import com.cdgn.model.Customer;

@WebServlet("/checkOut")
public class CheckOut extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String[] names = req.getParameterValues("name");
        String[] quantities = req.getParameterValues("quantity");
        String[] prices = req.getParameterValues("price");

        int totalAmount = 0;

        try {
            CustomerDao dao = new CustomerDao();

            // ⭐ Get logged customer ID from session
            Integer customerId = (Integer) req.getSession().getAttribute("customerId");

            // ⭐ customerId must not be null
            if (customerId == null) {
                throw new RuntimeException("Customer ID not found in session.");
            }

            // ⭐ Call updated createOrder(customerId)
            int orderId = dao.createOrder(customerId);

            for (int i = 0; i < names.length; i++) {
                CartItem c = new CartItem();
                c.setName(names[i]);
                c.setQuantity(Integer.parseInt(quantities[i]));
                c.setPrice(Integer.parseInt(prices[i]));

                int itemTotal = c.getQuantity() * c.getPrice();
                totalAmount += itemTotal;

                dao.saveOrderItem(orderId, c);
            }

            dao.updateOrderTotal(orderId, totalAmount);

            dao.commit();

            req.setAttribute("orderId", orderId);
            req.getSession().removeAttribute("cartItems");

            req.getRequestDispatcher("orderconfirm.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
