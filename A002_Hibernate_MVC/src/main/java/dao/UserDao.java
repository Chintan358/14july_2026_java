package dao;

import java.util.List;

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
			
			s.merge(u);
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


	public List<User> listUser() {
		
		Session s = sf.openSession();
		Transaction tx = s.beginTransaction();
		return s.createQuery("from User").list();
	}


	public int deleteUser(int id) {
		
		int i=0;
		Session s = sf.openSession();
		Transaction tx = s.beginTransaction();
		try {
			
			User u = s.load(User.class, id);
			s.delete(u);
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


	public User retriveUser(int id) {
		
		Session s = sf.openSession();
		Transaction tx = s.beginTransaction();
		return s.load(User.class, id);
	}
	
}
