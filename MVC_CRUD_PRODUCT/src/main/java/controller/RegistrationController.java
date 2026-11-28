package controller;

import java.io.IOException;

import dao.ProductDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Product;

@WebServlet("/reg")
public class RegistrationController extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String name = req.getParameter("name");
		double price = Double.parseDouble(req.getParameter("price"));
		int qty = Integer.parseInt(req.getParameter("qty"));
		
		Product pro = new Product();
		pro.setName(name);
		pro.setPrice(price);
		pro.setQty(qty);
		
		
		ProductDao dao = new ProductDao();
		int i =  dao.createProduct(pro);
		
		if(i>0)
		{
			req.setAttribute("success", "Product added successfully");
			req.getRequestDispatcher("index.jsp").forward(req, resp);
		}
		
		
	}
	
	
	
}
