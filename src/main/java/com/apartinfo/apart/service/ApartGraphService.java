package com.apartinfo.apart.service;

import java.util.ArrayList;

import org.springframework.ui.Model;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartFlatDto;

public class ApartGraphService implements ApartServiceInter{

	private ApartIDao apartIDao;
	
	public ApartGraphService(ApartIDao apartIDao) {
		this.apartIDao=apartIDao;
	}
	
	@Override
	public void execute(Model model) {
		// TODO Auto-generated method stub
		System.out.println("ApartGraphService()");
		
		
		//
		try {
			//월별 거래량 조회 리스트
			//ArrayList<ApartFlatDto> apartTradeDtos=apartIDao.apart_trade_month_list();
			//가격 분포 히스토그램
 		}catch(Exception e) {
			
		}
		
	}
	

}
