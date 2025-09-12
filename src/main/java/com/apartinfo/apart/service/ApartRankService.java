package com.apartinfo.apart.service;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.StringReader;
import java.math.BigDecimal;
import java.net.HttpURLConnection;
import java.net.URL;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;

import org.springframework.dao.DuplicateKeyException;
import org.springframework.ui.Model;
import org.w3c.dom.Document;
import org.w3c.dom.NodeList;
import org.w3c.dom.Element;
import org.xml.sax.InputSource;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartDto;
import com.apartinfo.apart.dto.ApartFlatDto;
import com.apartinfo.apart.dto.ApartOrderDto;

public class ApartRankService implements ApartServiceInter {

	private ApartIDao apartIDao;
	
	public ApartRankService(ApartIDao apartIDao) {
		this.apartIDao = apartIDao;
	}
	
			
	@Override
	public void execute(Model model) {
		// TODO Auto-generated method stub
		System.out.println("apartRankService");
		
		try {
			//아파트를 가져와서 아파트 가격 순위별로 조회 리스트
			ArrayList<ApartFlatDto> apartRankDtos=apartIDao.apart_rank_list();	
			
			//거래량/상승률 top 지역,단지
			ArrayList<ApartFlatDto> apartTradeTopDtos=apartIDao.apart_trade_rank_list();
			
			
			
			model.addAttribute("apartRankDtos",apartRankDtos);
			model.addAttribute("apartTradeTopDtos",apartTradeTopDtos);
			System.out.println("apartRankDto:"+apartRankDtos.get(0).getDanji());
		}catch(Exception e) {
			e.printStackTrace();
		}
	}

}