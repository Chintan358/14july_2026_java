package com;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String username = req.getParameter("username");
		String password = req.getParameter("password");
		
		if(username.equals("admin") && password.equals("admin"))
		{
			HttpSession session  = req.getSession();
			session.setAttribute("uname", username);
			req.getRequestDispatcher("home.jsp").forward(req, resp);
		}
		else
		{
			req.getRequestDispatcher("index.jsp").forward(req, resp);
		}
		
	}
}
