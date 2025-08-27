package com.apartinfo.apart.service;

import java.util.ArrayList;
import java.util.Map;

import org.springframework.ui.Model;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartDto2;
import com.apartinfo.apart.dto.ApartFlatDto;

import jakarta.servlet.http.HttpServletRequest;

public class ApartDetailService implements ApartServiceInter{

	private ApartIDao apartIDao;
	
	public ApartDetailService(ApartIDao apartIDao) {
		this.apartIDao=apartIDao;
	}
	
	//model도 key_value값으로 전달이 되서 map으로 받는게 가능한가
	//그런거 같네 model.addattribute에서 "request"라는 것으로 request변수를 전달했으니 앞에가 key 뒤에가 value일수 있네
	@Override
	public void execute(Model model) {
		// TODO Auto-generated method stub
		System.out.println("ApartDetailService()");
		
		Map<String, Object> map=model.asMap();
		HttpServletRequest request=(HttpServletRequest) map.get("request");
		
		
		String apartId=request.getParameter("apartId");
		Long apart_id=Long.parseLong(apartId);
		
		try {
			ArrayList<ApartFlatDto> apartFlatDtos=apartIDao.apart_select_by_id(apart_id);
			model.addAttribute("apartFlatDtos",apartFlatDtos);
		}catch(Exception e) {
			e.printStackTrace();
		}
		
	}
	

}
