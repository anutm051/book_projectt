
package bookproject.controller;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import bookproject.dao.BookDao;
import bookproject.dto.Book;


@Controller //to get request from dispatcher servlet and send response back to it
public class BookController {
 
	@RequestMapping("/i")
	@ResponseBody
	public  String insert(@ModelAttribute Book book) {
		System.out.println(book);
		
		BookDao bookDao=new BookDao();
		return bookDao.insert(book);
		
		
	}
	
	//localhost:1234/springmvc/fid?id=1
	//queryparam
	@RequestMapping("/fid")
	//@ResponseBody
	public  ModelAndView fetchById(@RequestParam("id") long id) {
		BookDao dao=new BookDao();
		Book book=dao.fetchById(id);
		ModelAndView modelAndView=new ModelAndView("Fetch.jsp");
		modelAndView.addObject("data", book);
		return modelAndView;
	}
	
	@RequestMapping("/did")
	@ResponseBody
	public  String deleteById(@RequestParam("id") long id) {
		BookDao dao=new BookDao();
		dao.deleteById(id);
		return "data deleted";
		
	}
	
	@RequestMapping("/fall")
	public ModelAndView fetchAll() {
		BookDao dao=new BookDao();
		List<Book> list=dao.fetchAll();
		ModelAndView mv=new ModelAndView("Fetch.jsp");//all data stored in list will store inside the this jsp file
		mv.addObject("data",list);
		return mv;
	}
	@RequestMapping("/dall")
	@ResponseBody
	public String deleteAll() {
		BookDao dao=new BookDao();
		return dao.deleteAll();		
	}
	@RequestMapping("/update")
	public ModelAndView edit(@ModelAttribute Book book) {
		BookDao dao=new BookDao();
		dao.edit(book);
		
		List<Book> list=dao.fetchAll();
		ModelAndView mv=new ModelAndView("Fetch.jsp");
		mv.addObject("data",list);
		return mv;
		
	}
	
	
}

