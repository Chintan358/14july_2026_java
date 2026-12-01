package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import model.Product;

public class ProductDao
{
		Connection cn = null;
		public ProductDao() {
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				cn = DriverManager
						.getConnection("jdbc:mysql://localhost:3306/14july_java","root","root");
			} catch (ClassNotFoundException | SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
		
		public int createProduct(Product pro) {
			int i=0;
			try {
				PreparedStatement ps = 
						cn.prepareStatement("insert into product values(?,?,?,?)");
				ps.setInt(1, 0);
				ps.setString(2, pro.getName());
				ps.setDouble(3, pro.getPrice());
				ps.setInt(4, pro.getQty());
				i = ps.executeUpdate();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			return i;
		}

		public ArrayList<Product> listProducts() {
		
			ArrayList<Product> products = new ArrayList();
			try {
				PreparedStatement ps = 
						cn.prepareStatement("select * from product");
				ResultSet rs = ps.executeQuery();
				while(rs.next())
				{
					Product p = new Product();
					p.setId(rs.getInt(1));
					p.setName(rs.getString(2));
					p.setPrice(rs.getDouble(3));
					p.setQty(rs.getInt(4));
					
					products.add(p);
				}
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
			
			
			return products;
		}
}
