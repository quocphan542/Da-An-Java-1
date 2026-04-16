package com.may.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import com.may.service.SessionService;
import com.may.dao.ProductDAO;
import com.may.entity.Account;
import com.may.entity.Category;
import com.may.entity.Product;

@Controller
@RequestMapping("/")
public class HomeController {
	@Autowired
	ProductDAO dao;
	@Autowired
	SessionService sessionService;

//@RequestMapping("product/all")
////	@RequestMapping("/login")
//	public String sort(Model model) {		
//		List<Product> items = dao.findAll(); // truy van tat ca				
//		model.addAttribute("items", items);
//		return "user/index";	

//	}
	@GetMapping
	public ModelAndView getRoot() {		
		return new ModelAndView("redirect:/index.php");
	}
	@RequestMapping("index.php")
	public String home(Model model) {
		List<Product> items = dao.findAll(); // chạy trang chủ
		model.addAttribute("items", items);
		return "user/index";
	}

	@RequestMapping(value = "products_detal", method = RequestMethod.GET)
	public ModelAndView productdetail(@RequestParam String masp, ModelAndView model) {
		model.setViewName("/user/productdetail");
		Account ac = sessionService.get("login"); //
		if (ac == null) {
			model.setViewName("/user/Login");
			return model;
		}
		Product item = dao.findById(Integer.valueOf(masp)).get();
		// chạy trang điều hướng
		model.addObject("item", item);
		return model;

	}
	
//	@GetMapping("resources/{path}")
//	public String getResource(@PathVariable("path") String path) {	
//		return path;
//	}

}
