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
public class ApartMapController {

	@Autowired
	private ApartIDao apartIDao;

	private ApartServiceInter apartServiceInter;

	// ajax서버
	@ResponseBody
	@RequestMapping(value = "/zoom", method = RequestMethod.GET, produces = "application/json; charset=UTF-8")
	public List<ApartFlatDto> getApartData(HttpServletRequest request, Model model) {

		System.out.println("zoomservice()");

		// 사용자의 줌 정도와 위도 경도
		String level = request.getParameter("level");
		String swLat = request.getParameter("swLat");
		String swLng = request.getParameter("swLng");
		String neLat = request.getParameter("neLat");
		String neLng = request.getParameter("neLng");

		int Level = Integer.parseInt(level);

		System.out.println("level" + level);

		System.out.println("swLat" + swLat + "swLng" + swLng + "neLat" + neLat + "neLng" + neLng);

		ArrayList<ApartFlatDto> result = apartIDao.apart_list_with_avg_price();

		try {
			if (Level >= 10) {
				System.out.println("시도 단위 조회 실행");
				result = apartIDao.apart_list_with_sido(swLat, swLng, neLat, neLng);
			} else if (Level <= 9 && Level >= 8) {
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
				System.out.println(" apartId: " + dto.getApartId());
				System.out.println("  ---------------");
			}
		} catch (Exception e) {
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

		// 서비스를 쓰는 것을 잘 못알아보겠네

		// 곧바로 mapper호출
		// 서비스 호출

		// 사용자의 위도 경도와 줌 정도 보낸다.
		apartServiceInter = new ApartZoomService(apartIDao);
		apartServiceInter.equals(model);

		return result;
	}
	/*
	 * public String getApartData(HttpServletRequest request,Model model) {
	 * 
	 * model.addAttribute("request",request); apartServiceInter=new
	 * ApartZoomService(apartIDao); apartServiceInter.execute(model);
	 * 
	 * return "/map"; }
	 */
	/*
	 * /price-trend?apartId='+apartId()) .then(response->response.json())
	 * .then(priceData->{ //시세 그래프 그리기 drawPriceChart(priceData); }) .catch(error=>{
	 * console.error('시세 데이터 로드 실패:', error); });
	 */

	// 거래내역 데이터 AJAX 요청
	/* fetch('/trade-list?apartId=' */
	// ajax 거래내역 데이터요청
	@ResponseBody
	@RequestMapping(value = "/trade-list", method = RequestMethod.GET, produces = "application/json; charset=UTF-8")
	public ArrayList<ApartFlatDto> getApartTradeList(HttpServletRequest request, Model model) {

		System.out.println("TradeListService()");

		String apartId = request.getParameter("apartId");

		Long apart_id = Long.parseLong(apartId);

		// result
		ArrayList<ApartFlatDto> result = null;

		// 거래내역을 조회
		try {
			result = apartIDao.apart_select_by_id(apart_id);
		} catch (Exception e) {
			e.printStackTrace();
		}

		System.out.println("아파트 아이디로 거래기록을 찾습니다.");

		return result;
	}

	@ResponseBody
	@RequestMapping(value = "/filter", method = RequestMethod.GET, produces = "application/json; charset=UTF-8")
	public ArrayList<ApartFlatDto> getApartFilterHighest(HttpServletRequest request, Model model) {

		String activeFilter = request.getParameter("activeFilter");
		String level = request.getParameter("level");
		String swLat = request.getParameter("swLat");
		String swLng = request.getParameter("swLng");
		String neLat = request.getParameter("neLat");
		String neLng = request.getParameter("neLng");

		int Level = Integer.parseInt(level);

		System.out.println(activeFilter);
		System.out.println("줌 레벨:"+Level);

		// result
		ArrayList<ApartFlatDto> result = null;

		// 신고가 거래내역을 조회
		/*
		 * try {
		 * 
		 * result = apartIDao.apart_filter_highest(swLat, swLng, neLat, neLng);
		 * 
		 * } catch (Exception e) { e.printStackTrace(); }
		 */

		
		Long activeFilterPriceStart=Long.valueOf(-1);
		Long activeFilterPriceEnd=Long.valueOf(0);
		if(activeFilter.equals("1억 미만")) {
			//가격이 1억미만검색
			activeFilterPriceStart=Long.valueOf(0);
			activeFilterPriceEnd=Long.valueOf(10000);
		}else if(activeFilter.equals("1억 ~ 5억")) {
			activeFilterPriceStart=Long.valueOf(10000);
			activeFilterPriceEnd=Long.valueOf(50000);
		}else if(activeFilter.equals("5억 ~ 10억")) {
			activeFilterPriceStart=Long.valueOf(50000);
			activeFilterPriceEnd=Long.valueOf(100000);
		}else if(activeFilter.equals("10억 이상")) {
			activeFilterPriceStart=Long.valueOf(100000);
			activeFilterPriceEnd=Long.valueOf("1000000000000");
		}
		
		int activeFilterAreaStart=-1;
		int activeFilterAreaEnd=0;
		
		if(activeFilter.equals("10평 미만")) {
			activeFilterAreaStart=0;
			activeFilterAreaEnd=33;
		}else if(activeFilter.equals("10평 ~ 20평")) {
			activeFilterAreaStart=33;
			activeFilterAreaEnd=66;
		}else if(activeFilter.equals("20평 ~ 30평")) {
			activeFilterAreaStart=66;
			activeFilterAreaEnd=99;
		}else if(activeFilter.equals("30평 ~ 40평")) {
			activeFilterAreaStart=99;
			activeFilterAreaEnd=132;
		}else if(activeFilter.equals("40평 이상")) {
			activeFilterAreaStart=132;
			activeFilterAreaEnd=165;
		}
		
		if(activeFilterPriceStart!=-1) {
			result=apartIDao.apart_filter_price(Level,activeFilterPriceStart,activeFilterPriceEnd,swLat,swLng,neLat,neLng);	
		}else if(activeFilterAreaStart!=-1) {
			result=apartIDao.apart_filter_Area(Level,activeFilterAreaStart,activeFilterAreaEnd,swLat,swLng,neLat,neLng);
		}else if(activeFilter.equals("신고가")) {
			result=apartIDao.apart_filter_price_highest(Level,swLat,swLng,neLat,neLng);
		}else if(activeFilter.equals("하락거래")) {
			result=apartIDao.apart_filter_price_down(Level,swLat,swLng,neLat,neLng);
		}
		
		// 결과 확인
	    System.out.println("=== 결과 확인 ===");
	    if(result != null && !result.isEmpty()) {
	        System.out.println("조회된 데이터 수: " + result.size());
	        System.out.println("첫 번째 데이터 평균가격: " + result.get(0).getAvgPrice());
	        for(int i = 0; i < Math.min(3, result.size()); i++) {
	            System.out.println((i+1) + "번째: " + result.get(i).getLocation() + " - " + result.get(i).getAvgPrice());
	        }
	    } else {
	        System.out.println("조회된 데이터가 없습니다.");
	        return new ArrayList<>();
	    }
		
		System.out.println("Price Start: " + activeFilterPriceStart);
		System.out.println("Price End: " + activeFilterPriceEnd);
		System.out.println("좌표 - SW: " + swLat + ", " + swLng);
		System.out.println("좌표 - NE: " + neLat + ", " + neLng);
		
		return result;
	}
	
	//필터를 받아서 해당 필터로 분기 검색 , activeFilter,level, 가격 
	

	/*
	 * //필터를 받아서 해당 필터로 분기 public void filteractiveFilter(int Level, String
	 * activeFilter, String swLat, String swLng, String neLat, String neLng) {
	 * 
	 * //activeFilter에 따라서 다른 매퍼를 동작 //위도에 따라서 일부데이터를 가져온다.
	 * 
	 * if(Level >=10 ) { if(activeFilter=="1억 미만" ) {
	 * apartIDao.apart_filter_under1price(swLat, swLng, neLat, neLng); }else
	 * if(activeFilter=="1억 ~ 5억") {
	 * apartIDao.apart_filter_under5price(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="5억 ~ 10억") {
	 * apartIDao.apart_filter_under10price(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="10억 이상") {
	 * apartIDao.apart_filter_up10price(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="20평 미만") {
	 * apartIDao.apart_filter_under20area(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="20평 이상 ~ 30평 미만") {
	 * apartIDao.apart_filter_under30area(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="30평 이상 ~ 40평 미만") {
	 * apartIDao.apart_filter_under40area(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="40평 이상") {
	 * apartIDao.apart_filter_up40area(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="신고가") { apartIDao.apart_filter_highest_sido(swLat, swLng,
	 * neLat, neLng);
	 * 
	 * }else if(activeFilter=="하락거래") { apartIDao.apart_filter_lowest_sido(swLat,
	 * swLng, neLat, neLng); } } else if(9>= Level || Level >=7) {
	 * if(activeFilter=="1억 미만" ) { apartIDao.apart_filter_under1price_gusi(swLat,
	 * swLng, neLat, neLng); }else if(activeFilter=="1억 ~ 5억") {
	 * apartIDao.apart_filter_under5price_gusi(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="5억 ~ 10억") {
	 * apartIDao.apart_filter_under10price_gusi(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="10억 이상") {
	 * apartIDao.apart_filter_up10price_gusi(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="20평 미만") {
	 * apartIDao.apart_filter_under20area_gusi(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="20평 이상 ~ 30평 미만") {
	 * apartIDao.apart_filter_under30area_gusi(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="30평 이상 ~ 40평 미만") {
	 * apartIDao.apart_filter_under40area_gusi(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="40평 이상") {
	 * apartIDao.apart_filter_up40area_gusi(swLat,swLng,neLat,neLng); }else
	 * if(activeFilter=="신고가") { apartIDao.apart_filter_highest_gusi(swLat, swLng,
	 * neLat, neLng);
	 * 
	 * }else if(activeFilter=="하락거래") { apartIDao.apart_filter_lowest_gusi(swLat,
	 * swLng, neLat, neLng); } }
	 * 
	 * if(activeFilter=="1억 미만" ) { apartIDao.apart_filter_highest(swLat, swLng,
	 * neLat, neLng); }else if(activeFilter=="1억 ~ 5억") {
	 * 
	 * }else if(activeFilter=="5억 ~ 10억") {
	 * 
	 * }else if(activeFilter=="10억 이상") {
	 * 
	 * }else if(activeFilter=="20평 미만") {
	 * 
	 * }else if(activeFilter=="20평 이상 ~ 30평 미만") {
	 * 
	 * }else if(activeFilter=="30평 이상 ~ 40평 미만") {
	 * 
	 * }else if(activeFilter=="40평 이상") {
	 * 
	 * }else if(activeFilter=="신고가") {
	 * 
	 * apartIDao.apart_filter_highest(swLat, swLng, neLat, neLng) }else
	 * if(activeFilter=="하락거래") {
	 * 
	 * }
	 * 
	 * }
	 */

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