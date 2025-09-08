package com.apartinfo.apart.service;

import java.util.ArrayList;

import org.springframework.ui.Model;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartFlatDto;
import com.fasterxml.jackson.databind.ObjectMapper;

public class ApartChartService implements ApartServiceInter{

	private ApartIDao apartIDao;
	
	public ApartChartService(ApartIDao apartIDao) {
		this.apartIDao=apartIDao;
	}
	
	@Override
	public void execute(Model model) {
		// TODO Auto-generated method stub
		System.out.println("ApartChartService()");
		
		//차트 서비스를 시행할 것 //차트 서비스는 차트를 가지고 
		//지역별 아파트 가격 차트
		//평형별 아파트 가격 차트(평균)
		//월별 아파트 거래량 그래프
		//지역별 아파트 거래량 그래프 
		//층수별 아파트 가격 그래프
		//건축년도와 가격 상관관계
		
		
		//지역별 아파트 리스트 조회
		ArrayList<ApartFlatDto> apartRegionDtos=apartIDao.apart_region_list();
		
		//평형별 아파트 가격 차트(평균)
		ArrayList<ApartFlatDto> apartAreaDtos=apartIDao.apart_area_list();
		
		//가격대별 거래량 리스트
		ArrayList<ApartFlatDto> apartTradeDtos=apartIDao.apart_trade_list();
		
		//창피한줄은 안다마는 ,지역별 아파트 거래량 차트
		//ArrayList<ApartFlatDto> apartRegionTradeDtos=apartIDao.apart_region_trade_list();
		
		//층수별 아파트 가격 차트
		//ArrayList<ApartFlatDto> apartFloorDtos=apartIDao.apart_floor_list();
		
		try {
			ObjectMapper mapper=new ObjectMapper();
			String apartRegionJson =mapper.writeValueAsString(apartRegionDtos);
			String apartAreaJson =mapper.writeValueAsString(apartAreaDtos);
			String apartTradeJson =mapper.writeValueAsString(apartTradeDtos);
			//적이라고 본다.
			//본인을 위할것
			
			//String apartRegionTradeJson=mapper.writeValueAsString(apartRegionTradeDtos);
			//String apartFloorJson=mapper.writeValueAsString(apartFloorDtos);
			System.out.println("apartTradeJson"+apartTradeDtos.get(0).getTradeCount());
			
			model.addAttribute("apartRegionJson",apartRegionJson);
			model.addAttribute("apartAreaJson",apartAreaJson);
			model.addAttribute("apartTradeJson",apartTradeJson);
			
			
			//model.addAttribute("apartRegionJson",apartRegionJson);
			//model.addAttribute("apartFloorDtos",apartFloorDtos);
			
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		

//		//건축년도별 가격 
//		ArrayList<ApartFlatDto> apartBuildYearDtos=apartIDao.apart_build_year_list();
//		
		//model.addAttribute("apartRegionDtos",apartRegionDtos);
		//model.addAttribute("apartAreaDtos",apartAreaDtos);
		/* model.addAttribute("apartBuildYearDtos",apartBuildYearDtos); */
	}
	
	
	
	

}
