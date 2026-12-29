package dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import model.User;

public class UserDao {
		
	SessionFactory sf = null;
	public UserDao() {
		
		sf = new Configuration()
				.configure("hibernate.cfg.xml")
				.addAnnotatedClass(User.class)
				.buildSessionFactory();	
	}
	
	
	public int createUser(User u)
	{
		int i=0;
		Session s = sf.openSession();
		Transaction tx = s.beginTransaction();
		try {
			
			s.persist(u);
			tx.commit();
			i=1;
			
		} catch (Exception e) {
			
			tx.rollback();
		}
		finally {
			s.close();
		}
		
		return i;
		
	}
	
}
