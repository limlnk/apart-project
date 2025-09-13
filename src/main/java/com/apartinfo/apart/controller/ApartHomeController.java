package com.apartinfo.apart.controller;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.math.BigDecimal;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;

import org.json.JSONArray;
import org.json.JSONObject;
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
public class ApartHomeController {
	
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
	
	@RequestMapping("/search")
	public String search(HttpServletRequest request, Model model) {
		
		/*
		 * model.addAttribute("request",request); apartServiceInter=new
		 * SearchService(apartIDao); apartServiceInter.execute(model);
		 */
		
		System.out.println("search");
		
		try {
			//sgg와 danji로 검색해서 위도경도를 불러오는 구문
	        BigDecimal latitude=null;
	        BigDecimal longitude=null;
	        
	        String apikey="4e7e4d2b1d544d871a720858c31e72b2";
	        String sgg2="서울특별시 동작구 상도동";
            String dunji2="상도역롯데캐슬파크엘";
            String bonbun="0904";
            String bubun="0000";
            
            String query2= sgg2+" "+bonbun+" "+bubun;
            
           

	        String query="서울특별시 종로구" +" "+"무악동";
	        String apiUrl="https://dapi.kakao.com/v2/local/search/address.json?query="+URLEncoder.encode(query2,"UTF-8");
	        
	        //https://dapi.kakao.com/v2/local/search/address.json?query=서울특별 종루 무악 &authorization&kakao "+URLEncoder.encode(query,"UTF-8");
	        URL url=new URL(apiUrl);
	        HttpURLConnection conn=(HttpURLConnection) url.openConnection();
	        conn.setRequestMethod("GET");
	        conn.setRequestProperty("Authorization", "KakaoAK " + apikey); // ✅ apiKey 붙여야 함
	        
	        BufferedReader br=new BufferedReader(new InputStreamReader(conn.getInputStream(),"UTF-8"));		           
	        StringBuilder sb = new StringBuilder();
	        String line;
	        
	        while((line= br.readLine())!=null){
	        	sb.append(line);
	        	
	        }
	        br.close();
	        // 응답 코드를 먼저 확인하는 코드로 수정
	        int responseCode = conn.getResponseCode();
	        System.out.println("HTTP 응답 코드: " + responseCode);

	       
	        if (responseCode == 401) {
	            System.err.println("API 키 인증 실패 - 키를 확인해주세요");
	            // 오류 메시지 상세 확인
	            BufferedReader errorReader = new BufferedReader(
	                new InputStreamReader(conn.getErrorStream(), "UTF-8"));
	            StringBuilder errorMsg = new StringBuilder();
	            String errorLine;
	            while ((errorLine = errorReader.readLine()) != null) {
	                errorMsg.append(errorLine);
	            }
	            System.out.println("오류 상세: " + errorMsg.toString());
	            return "/search";
	        }
	        
	        // JSON 파싱 (Gson 사용 예시)
	        String response = sb.toString(); // 카카오 API 응답 JSON
	        JSONObject json = new JSONObject(response);

	        // documents 배열 추출
	        JSONArray documents = json.getJSONArray("documents");

	        if (documents.length() > 0) {
	        	JSONObject location = documents.getJSONObject(0);
	        	String address_name=location.getString("address_name");
	        	String lat= location.getString("y");
	        	String log= location.getString("x");
	        	
	        	latitude =new BigDecimal(lat); 
	        	longitude=new BigDecimal(log);       	
	        	
	        	System.out.println("주소명: "+address_name+"위도: " + latitude + ", 경도: " + longitude);
	        	
	        	model.addAttribute("latitude",latitude);
	        	model.addAttribute("longitude",longitude);
	        	
	        } else {
	        	System.out.println("검색 결과 없음");
	        }
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		
		return "/search";
	}
	
	

}
