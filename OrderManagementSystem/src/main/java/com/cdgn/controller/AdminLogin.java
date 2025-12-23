package com.cdgn.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/adminlogin")
public class AdminLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email= request.getParameter("email");
		String password= request.getParameter("password");
		if(email.equals("bhanu2k24@gmail.com") && password.equals("Bhanu@777")) {
			HttpSession session= request.getSession(false);
			session.setAttribute("email", email);
			session.setAttribute("password", password);
			response.sendRedirect("admin.jsp");
			
			
			
		}
	
		
		
	}

	
}
