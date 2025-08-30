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
		
		// 사용자의 줌 정도와 위도 경도
		String zoomLevel=request.getParameter("zoom");
		String swLat=request.getParameter("swLat");	
		String swLng=request.getParameter("swLng");
		String neLat=request.getParameter("neLat");
		String neLng=request.getParameter("neLng");
		
		
		ArrayList<ApartFlatDto> result= null;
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