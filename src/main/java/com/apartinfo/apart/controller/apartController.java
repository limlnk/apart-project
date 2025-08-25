package com.apartinfo.apart.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.service.ApartChartService;
import com.apartinfo.apart.service.ApartDetailService;
import com.apartinfo.apart.service.ApartHomeService;
import com.apartinfo.apart.service.ApartMapService;
import com.apartinfo.apart.service.ApartServiceInter;
import com.apartinfo.apart.service.ApartWriteService;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class apartController {

	@Autowired
	private ApartIDao apartIDao;
	
	private ApartServiceInter apartServiceInter;
	
	@RequestMapping("/home")
	public String home(HttpServletRequest request,Model model) {
		
		model.addAttribute("request",request);
		apartServiceInter=new ApartHomeService(apartIDao);
		apartServiceInter.execute(model);
		
		return "home/home";
	}
	
	@RequestMapping("/chart")
	public String chart(Model model) {
		
		apartServiceInter=new ApartChartService(apartIDao);
		apartServiceInter.execute(model);
		
		return "chart/chart";
	}
	
	
	@RequestMapping("/map")
	public String map(Model model) {
		
		apartServiceInter=new ApartMapService(apartIDao);
		apartServiceInter.execute(model);
		
		return "map/map";
	}
	
	@RequestMapping("/apart_detail")
	public String apart_detail(Model model) {
		
		apartServiceInter=new ApartDetailService(apartIDao);
		apartServiceInter.execute(model);
		
		return "/apart_detail";
	}
	
	@RequestMapping("/apart_write")
	public String apart_write(Model model) {
		
		apartServiceInter=new ApartWriteService(apartIDao);
		apartServiceInter.execute(model);
		
		return "redirect:/home";
	}
	
}
