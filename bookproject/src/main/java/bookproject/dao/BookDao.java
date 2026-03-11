package bookproject.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import javax.persistence.Query;


import bookproject.dto.Book;

public class BookDao {
	EntityManagerFactory emf=Persistence.createEntityManagerFactory("dev1");
	EntityManager em=emf.createEntityManager();
	EntityTransaction et=em.getTransaction();
	
	public String insert(Book book) {
		et.begin();
		em.persist(book);
		et.commit();
		return "data inserted";
		
	}
	public Book fetchById(long id) {
		Book book=em.find(Book.class, id);
		return book;
	}
	public String deleteById(long id) {
		Book book=em.find(Book.class, id);
		if(book==null) {
			return "data not found";
		}
		else {
			et.begin();
			em.remove(book);
			et.commit();
			return "data deleted";
		}
	}
	public List<Book> fetchAll() {
		Query q=em.createQuery("select a from Book a");//instead of Astritch used a here
		List<Book> list=q.getResultList();
		if(list.isEmpty()) {
			return null;
		}
		else {
			return list;
		}
	}
	public void edit(Book book) {
		et.begin();
		em.merge(book);
		et.commit();
		
	}
		public String deleteAll() {
			Query q=em.createQuery("select a from Book a");
			List<Book> list=q.getResultList();
			if(!list.isEmpty()) {
				et.begin();
				for(Book s:list) {
					em.remove(s);
				}
				et.commit();
				return "data deleted";	
		}
			else {
				return "no data";
			}
	}
}