package com;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/reg")
public class RegServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String uname = req.getParameter("uname");
		String email = req.getParameter("email");
		String phone = req.getParameter("phone");
		String pass = req.getParameter("pass");
		
		PrintWriter pw = resp.getWriter();
		pw.print("<h1>Username : "+uname+"</h1>");
		pw.print("<h1>Email : "+email+"</h1>");
		pw.print("<h1>Phone : "+phone+"</h1>");
		pw.print("<h1>password : "+pass+"</h1>");
		
	}
	
}
