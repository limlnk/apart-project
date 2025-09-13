package com.apartinfo.apart.service;

import java.util.ArrayList;

import org.springframework.ui.Model;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartFlatDto;
import com.fasterxml.jackson.databind.ObjectMapper;

public class ApartGraphService implements ApartServiceInter{

	private ApartIDao apartIDao;
	
	public ApartGraphService(ApartIDao apartIDao) {
		this.apartIDao=apartIDao;
	}
	
	@Override
	public void execute(Model model) {
		// TODO Auto-generated method stub
		System.out.println("ApartGraphService()");
		
		try {
			//월별 거래량 조회 리스트
			ArrayList<ApartFlatDto> apartMonthsDtos=apartIDao.apart_months_list();
			
			//서울특별시 구별 거래량 조회 리스트
			//서울 특별시 25개 구별 월간 상승량 하락량 
			
			
			ObjectMapper mapper=new ObjectMapper();
			String apartMonthsJson=mapper.writeValueAsString(apartMonthsDtos);
			
			// 그래프 서비스 추가
			
			//랭크 지표 추가
				
			model.addAttribute("apartMonthsJson",apartMonthsJson);
			System.out.println("apartMonthsJson:"+apartMonthsDtos.get(0).getDanji());
 		}catch(Exception e) {
			e.printStackTrace();
		}
		
	}
	

}
