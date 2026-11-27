package controller;

import java.io.IOException;

import dao.StudentDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Student;

@WebServlet("/reg")
public class RegController extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String id = req.getParameter("id");
		String name = req.getParameter("name");
		String email= req.getParameter("email");
		int age = Integer.parseInt(req.getParameter("age"));
		
		
		
		Student st = new Student();
		st.setName(name);
		st.setEmail(email);
		st.setAge(age);
		
		StudentDao dao = new StudentDao();
		
		if(id.equals(""))
		{
			int i = dao.createStudent(st);
			if(i>0)
			{
				req.setAttribute("success", "Registration successfully !!!");
				req.getRequestDispatcher("index.jsp").forward(req, resp);
			}
		}
		else
		{
			st.setId(Integer.parseInt(id));
			int i = dao.updateStudent(st);
			if(i>0)
			{
				req.setAttribute("success", "Update successfully !!!");
				req.getRequestDispatcher("index.jsp").forward(req, resp);
			}
		}
		
		
	}
}
