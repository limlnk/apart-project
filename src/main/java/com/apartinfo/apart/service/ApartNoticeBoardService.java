package com.apartinfo.apart.service;

import java.util.ArrayList;

import org.springframework.ui.Model;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartFlatDto;
import com.fasterxml.jackson.databind.ObjectMapper;

public class ApartNoticeBoardService implements ApartServiceInter{

	private ApartIDao apartIDao;
	
	public ApartNoticeBoardService(ApartIDao apartIDao) {
		this.apartIDao=apartIDao;
	}
	
	@Override
	public void execute(Model model) {
		// TODO Auto-generated method stub
		System.out.println("ApartNoticeBoardService()");
		
		
	}
	
	
}
