package com.cdgn.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.cdgn.model.CartItem;

/**
 * Servlet implementation class AddToCart
 */
@WebServlet("/addToCart")
public class AddToCart extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        int price = Integer.parseInt(request.getParameter("price"));
        String imageUrl = request.getParameter("imageUrl");

        HttpSession session = request.getSession();

        ArrayList<CartItem> cart = (ArrayList<CartItem>) session.getAttribute("cartItems");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        boolean exists = false;

        // If same item already exists → increase quantity
        for (CartItem item : cart) {
            if (item.getId() == id) {
                item.setQuantity(item.getQuantity() + 1);
                exists = true;
                break;
            }
        }

        // Add new item
        if (!exists) {
            cart.add(new CartItem(id, name, price, imageUrl, 1));
        }
        int grandTotal = 0;
        for (CartItem item : cart) {
            grandTotal += item.getPrice() * item.getQuantity();
        }

        session.setAttribute("grandTotal", grandTotal);


        session.setAttribute("cartItems", cart);

        response.sendRedirect("cartpage.jsp");
	}

}
