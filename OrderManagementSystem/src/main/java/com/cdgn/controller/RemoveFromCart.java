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

@WebServlet("/removeFromCart")
public class RemoveFromCart extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int productId = Integer.parseInt(request.getParameter("productId"));

        HttpSession session = request.getSession();
        ArrayList<CartItem> cart = (ArrayList<CartItem>) session.getAttribute("cartItems");

        if (cart != null) {
            cart.removeIf(item -> item.getId() == productId);
        }

        session.setAttribute("cartItems", cart);
        response.sendRedirect("cartpage.jsp");
    }
}