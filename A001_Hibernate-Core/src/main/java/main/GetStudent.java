package main;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import model.Student;

public class GetStudent {
	public static void main(String[] args) {
		
		SessionFactory sf  = 
						new Configuration().
						configure("hibernate.cfg.xml")
						.addAnnotatedClass(Student.class)
						.buildSessionFactory();
		
		Session s = sf.openSession();
		Transaction tx = s.beginTransaction();
		
//		List<Student> st = s.createQuery("from Student").list();
//		for(Student stu  :st)
//		{
//			System.out.println(stu.getId()+" "+stu.getName()+" "+stu.getEmail());
//		}
		
		Student stu = s.get(Student.class, 1);
		System.out.println(stu.getId()+" "+stu.getName()+" "+stu.getEmail());
	
		s.delete(stu);
		tx.commit();
	
	}
}
