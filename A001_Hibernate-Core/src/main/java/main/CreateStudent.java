package main;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import model.Student;

public class CreateStudent {
	public static void main(String[] args) {
		
		
		Student st = new Student();
		//st.setId(1);
		st.setName("Yash raj");
		st.setEmail("yash@gmail.com");
		
		
		
		Configuration cfg = new Configuration();
		cfg.configure("hibernate.cfg.xml");
		cfg.addAnnotatedClass(Student.class);
		
		SessionFactory sf = cfg.buildSessionFactory();
		
		Session s = sf.openSession();
		Transaction tx = s.beginTransaction();
		//s.persist(st);
		s.merge(st);
		tx.commit();
		
		
		
		
		
		
	}
}
