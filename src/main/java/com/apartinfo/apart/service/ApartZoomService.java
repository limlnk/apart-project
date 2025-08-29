package com.apartinfo.apart.service;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.StringReader;
import java.math.BigDecimal;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Map;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;

import org.json.JSONArray;
import org.json.JSONObject;
import org.springframework.ui.Model;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartFlatDto;
import com.apartinfo.apart.dto.ItemDto;

import jakarta.servlet.http.HttpServletRequest;

public class ApartZoomService implements ApartServiceInter {

	private ApartIDao apartIDao;

	private String url;
	private String apiurl;
	private String kakaomapapikey = "d1b3416f07275e5515d6e5f5f3fdb500";

	public ApartZoomService(ApartIDao apartIDao) {
		this.apartIDao = apartIDao;
	}

	@Override
	public void execute(Model model) {
		// TODO Auto-generated method stub
		System.out.println("ApartMapService()");

		// 지도에서 사용자 위치를 가져오고 사용자 위치에 따라 주변 아파트 정보를 나타내기 --이거 하자
		// 지도에서 사용자가 누르는 왼쪽에 카테고리들을 바탕으로 카테고리들을 누르는 것으로 지도에 마커로 표시
		// 지도에서 사용자가 누르는 마커를 바탕으로 왼쪽 화면에 창으로 아파트 시세정보와 상세정보를 나타내기

		// 첫 화면에는 모든 데이터가 전부 다 나와야한다. 그래야 모든 아파트의 상태를 확인할수 있기 때문이다.

		Map<String, Object> map = model.asMap();
		HttpServletRequest request = (HttpServletRequest) map.get("request");
		
		String zoom=request.getParameter("zoom");
		Integer zoominteger=Integer.parseInt(zoom);
		
		if( zoominteger >= 12) {
			//도단위의 검색
		}else if(11 >= zoominteger || zoominteger >=10) {
			//시단위 검색
		}else if(9>= zoominteger || zoominteger >= 8) {
			//구단위 검색 
		}else if(7>= zoominteger || zoominteger >=6) {
			//동단위 검색
		}else if(5>= zoominteger ) {
			//아파트 마커
		}
		
		
	}


}
