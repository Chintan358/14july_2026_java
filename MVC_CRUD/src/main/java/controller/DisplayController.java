package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Student;

import java.io.IOException;
import java.util.List;

import dao.StudentDao;


@WebServlet("/display")
public class DisplayController extends HttpServlet {
	
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		StudentDao dao = new StudentDao();
		List<Student> al =  dao.listStudent();
		
		req.setAttribute("students", al);
		req.getRequestDispatcher("display.jsp").forward(req, resp);
		
		
	}

	

}
