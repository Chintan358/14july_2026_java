package controller;

import java.io.IOException;

import dao.UserDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;

@WebServlet("/reg")
public class RegController extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String uname = req.getParameter("uname");
		String pass = req.getParameter("pass");
		
		User u = new User();
		u.setName(uname);
		u.setPass(pass);
		
		UserDao dao = new UserDao();
		int i =  dao.register(u);
		
		if(i>0)
		{
			req.setAttribute("msg", "Registration successfully");
			req.getRequestDispatcher("reg.jsp").forward(req, resp);
		}
		
	}
}
