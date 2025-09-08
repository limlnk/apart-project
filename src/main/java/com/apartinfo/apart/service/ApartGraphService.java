package com.apartinfo.apart.service;

import org.springframework.ui.Model;

import com.apartinfo.apart.dao.ApartIDao;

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
			
		}catch(Exception e) {
			
		}
		
	}
	

}
