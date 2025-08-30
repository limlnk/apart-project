package com.apartinfo.apart.service.apart;

import java.util.ArrayList;
import java.util.Map;

import org.springframework.ui.Model;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartDto2;
import com.apartinfo.apart.service.ApartServiceInter;

import jakarta.servlet.http.HttpServletRequest;

public class ApartListService implements ApartServiceInter{

	private ApartIDao apartIDao;
	
	public ApartListService(ApartIDao apartIDao) {
		this.apartIDao=apartIDao;
	}
	
	@Override
	public void execute(Model model) {
		// TODO Auto-generated method stub
		System.out.println("ApartListService()");
		//
		Map<String,Object> map=model.asMap();
		HttpServletRequest request=(HttpServletRequest) map.get("request");
		
		
		String choice=request.getParameter("choice");
		String keyword=request.getParameter("keyword");
		
		System.out.println(choice);
		System.out.println(keyword);
		
		try {
			ArrayList<ApartDto2> apartDtos=apartIDao.searchApart(keyword);
			System.out.println(apartDtos.get(0).getDanji());
			model.addAttribute("apartDtos",apartDtos);
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	

}
