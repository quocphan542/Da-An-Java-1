package com.may.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import com.may.entity.Account;
import com.may.entity.ResponseDTO;
import com.may.entity.orderDTO;
import com.may.service.SessionService;


@Controller
@RequestMapping("/payment")
public class PaymentController {
	@Autowired
	SessionService sessionService;
	
	@RequestMapping(value = "/check", method = RequestMethod.POST)
	public @ResponseBody ResponseDTO loginAuth(@RequestBody orderDTO order) {
		//luu db order o day luu theo cau truc db..
		
		return new ResponseDTO("thực hiện đặt hàng thanh cong mã don hang bang la ...",false);
	}
	
	@RequestMapping(value = "/CartDetail", method = RequestMethod.GET)
	public ModelAndView getCartDetailView(ModelAndView model) {
		model.setViewName( "user/CartDetail");
		Account ac = sessionService.get("login"); 
		if (ac == null) {
			model.setViewName("/user/Login");
			return model;
		}		
		return model;
	}
}
