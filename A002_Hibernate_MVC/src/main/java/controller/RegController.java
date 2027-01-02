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
		
		
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String pass = req.getParameter("password");
		String id = req.getParameter("id");
		System.out.println(id);
		User u = new User();
		u.setName(name);
		u.setEmail(email);
		u.setPassword(pass);
		
		if(!id.equals("") )
		{
			u.setId(Integer.parseInt(id));
		}
		
		UserDao dao = new UserDao();
		int i = dao.createUser(u);
		if(i>0)
		{
			req.setAttribute("success", "Registration successfully");
			req.getRequestDispatcher("index.jsp").forward(req, resp);
		}
	}
}
