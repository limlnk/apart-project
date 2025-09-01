package com.apartinfo.apart.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.stereotype.Repository;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartFlatDto;
import com.apartinfo.apart.service.ApartDetailService;
import com.apartinfo.apart.service.ApartServiceInter;
import com.apartinfo.apart.service.ApartZoomService;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class MapController {
	
	@Autowired
	private ApartIDao apartIDao;
	
	private ApartServiceInter apartServiceInter;
	
	//ajax서버
	@ResponseBody
	@RequestMapping(value="/zoom", method=RequestMethod.GET, produces="application/json; charset=UTF-8")
	public List<ApartFlatDto> getApartData1(HttpServletRequest request,Model model){
		
		
		System.out.println("zoomservice()");
		
		// 사용자의 줌 정도와 위도 경도
		String level=request.getParameter("level");
		String swLat=request.getParameter("swLat");	
		String swLng=request.getParameter("swLng");
		String neLat=request.getParameter("neLat");
		String neLng=request.getParameter("neLng");
		
		int Level=Integer.parseInt(level);
		
		
		System.out.println("level"+level);
		
		System.out.println("swLat"+swLat+"swLng"+swLng+"neLat"+neLat+"neLng"+neLng);
		
		ArrayList<ApartFlatDto> result= apartIDao.apart_list_with_avg_price();
		
		
		
		try {
	        if (Level >= 11) {
	            System.out.println("시도 단위 조회 실행");
	            result = apartIDao.apart_list_with_sido(swLat, swLng, neLat, neLng);
	        } else if (Level <= 10 && Level >= 8) {
	            System.out.println("구시 단위 조회 실행");
	            result = apartIDao.apart_list_with_gusi(swLat, swLng, neLat, neLng);
	        } else if (Level <= 7 && Level >= 5) {
	            System.out.println("동구 단위 조회 실행");
	            result = apartIDao.apart_list_with_donggu(swLat, swLng, neLat, neLng);
	        } else {
	            System.out.println("일반 위치 조회 실행");
	            result = apartIDao.apart_list_with_location(swLat, swLng, neLat, neLng);
	        }
	        
	        
	     // 결과 로깅
            for (ApartFlatDto dto : result) {
                System.out.println("결과 데이터:");
                System.out.println("  location: " + dto.getLocation());
                System.out.println("  avgPrice: " + dto.getAvgPrice());
                System.out.println("  dealCount: " + dto.getTradeCount());
                System.out.println("  ---------------");
            }
		}catch(Exception e) {    
	    	e.printStackTrace();
	    }
		/*
		 * try {
		 * 
		 * // int zoom=Integer.parseInt(zoomLevel);
		 * 
		 * if(zoom>=12) { result=apartIDao.getApartWithDo(); }else if(11 >= zoom ||zoom
		 * >=10) { result=apartIDao.getApartWithSi(); }else if(9>= zoom || zoom >=8) {
		 * result=apartIDao.getApartWithGu(); }else if(7>=zoom ||zoom>=6) {
		 * result=apartIDao.getApartWithDong(); }else if(5>= zoom) {
		 * result=apartIDao.getApartWithApart(); } }
		 */
		
		//서비스를 쓰는 것을 잘 못알아보겠네

		
		//곧바로 mapper호출
		 // 서비스 호출

		// 사용자의 위도 경도와 줌 정도 보낸다.
		apartServiceInter=new ApartZoomService(apartIDao);
		apartServiceInter.equals(model);
		
	
		
		
		return result;
	}
	public String getApartData(HttpServletRequest request,Model model) {
		
		model.addAttribute("request",request);
		apartServiceInter=new ApartZoomService(apartIDao);
		apartServiceInter.execute(model);
		
		return "/map";
	}
}
/*
 * @GetMapping("/map")
 * 
 * @ResponseBody public List<ApartDto> getApartData(@RequestParam int zoom,
 * 
 * @RequestParam(required = false) Double latitude,
 * 
 * @RequestParam(required = false) Double longitude) { List<ApartDto> result;
 * 
 * if(zoom <= 2) { // 시 단위 데이터 조회 result = apartService.getCityLevelData(); }
 * else if(zoom <= 4) { // 구/동 단위 데이터 조회 result =
 * apartService.getDistrictLevelData(); } else { // 아파트 단위 데이터 조회 result =
 * apartService.getApartmentLevelData(); }
 * 
 * return result; }
 */