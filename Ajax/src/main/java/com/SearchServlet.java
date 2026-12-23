package com;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {
		@Override
		protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			
			String q = req.getParameter("q");
			
			PrintWriter pw  =resp.getWriter();
			String st = "";
			
			if(q.equalsIgnoreCase("electronics"))
			{
				st+="<ul><li>Fan</li><li>TV</li><li>Fridge</li></ul>";
			}
			else if(q.equalsIgnoreCase("cloths"))
			{
				st+="<ul><li>Shirt</li><li>Tshirt</li><li>Cap</li></ul>";
			}
			else {
				st+="No data found";
			}
			
			pw.append(st);
			
		}
}
