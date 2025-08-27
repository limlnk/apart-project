package com.apartinfo.apart.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.service.ApartDetailService;
import com.apartinfo.apart.service.ApartHomeService;
import com.apartinfo.apart.service.ApartServiceInter;
import com.apartinfo.apart.service.apart.ApartListService;

import jakarta.servlet.http.HttpServletRequest;


@Controller
public class ApartController2 {
	
	@Autowired
	private ApartIDao apartIDao;
	
	private ApartServiceInter apartServiceInter;
	
	
	@RequestMapping("/apart_list")
	public String home(HttpServletRequest request,Model model) {
		
		model.addAttribute("request",request);
		apartServiceInter=new ApartListService(apartIDao);
		apartServiceInter.execute(model);
		
		return "apart_list";
	}
	
	@RequestMapping("/apart_detail")
	public String apart_detail(HttpServletRequest request, Model model) {
		
		model.addAttribute("request",request);
		apartServiceInter=new ApartDetailService(apartIDao);
		apartServiceInter.execute(model);
		
		return "/apart_detail";
	}
	
	
	

}
