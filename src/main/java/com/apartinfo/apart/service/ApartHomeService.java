package com.apartinfo.apart.service;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.StringReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;

import org.json.JSONArray;
import org.json.JSONObject;
import org.springframework.ui.Model;
import org.w3c.dom.Document;
import org.w3c.dom.NodeList;
import org.w3c.dom.Node;
import org.w3c.dom.Element;
import org.xml.sax.InputSource;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ItemDto;
import com.fasterxml.jackson.databind.ObjectMapper;

import jakarta.servlet.http.HttpServletRequest;

public class ApartHomeService implements ApartServiceInter {

    private ApartIDao apartIDao;
    
    private String url;
    private String apiurl;
    private String kakaopayapikey="d1b3416f07275e5515d6e5f5f3fdb500";

    public ApartHomeService(ApartIDao apartIDao) {
        this.apartIDao = apartIDao;
    }

    @Override
    public void execute(Model model) {
        System.out.println("ApartHomeService()");

        Map<String,Object> map=model.asMap();
		HttpServletRequest request=
				(HttpServletRequest) map.get("request");
		
		String latitude=request.getParameter("latitude");
		String longitude=request.getParameter("longitude");
		
		
		String lawdCd = "11110";
        //
		// 1. 역지오 코딩
		try {
			lawdCd=getLawdCdByCoordinates(latitude, longitude, kakaopayapikey);
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		
		// 2. ✅ 30일간의 모든 거래 데이터 수집 (중복 제거 안함)
	    ArrayList<ItemDto> allItemList = new ArrayList<>();
	    List<String> searchDates = generateLast30Days(); // 정확히 30일
	    
	    System.out.println("수집할 날짜 목록: " + searchDates.size() + "일");
	    
	    int totalProcessed = 0;
	    int successfulRequests = 0;
	    
	    for (String dateYMD : searchDates) {
	        try {
	            System.out.println("(" + (totalProcessed + 1) + "/30) " + dateYMD + " 데이터 수집 중...");
	            
	            // 각 날짜별로 데이터 요청
	            List<ItemDto> dailyData = getApartmentDataForDate(lawdCd, dateYMD);
	            allItemList.addAll(dailyData);
	            
	            successfulRequests++;
	            System.out.println("✅ " + dateYMD + " 완료: " + dailyData.size() + "건");
	            
	            // API 호출 제한을 위한 딜레이 (1초)
	            Thread.sleep(1000);
	            
	        } catch (Exception e) {
	            System.out.println("❌ " + dateYMD + " 수집 실패: " + e.getMessage());
	        }
	        
	        totalProcessed++;
	    }
	    
	    
	    System.out.println("🎉 데이터 수집 완료!");
	    System.out.println("- 처리된 일수: " + totalProcessed + "일");
	    System.out.println("- 성공한 요청: " + successfulRequests + "개");
	    System.out.println("- 총 수집 데이터: " + allItemList.size() + "건");
	    
	    // ✅ 중복 제거 하지 않고 모든 데이터 전송
	    // 대신 아파트별로 그룹화된 데이터도 함께 전송
	    Map<String, List<ItemDto>> apartmentGroups = groupByApartment(allItemList);
	    
	    model.addAttribute("itemlist", allItemList); // 모든 거래 데이터
	    model.addAttribute("apartmentGroups", apartmentGroups); // 아파트별 그룹
	    model.addAttribute("success", true);
	    model.addAttribute("totalCount", allItemList.size());
	    model.addAttribute("apartmentCount", apartmentGroups.size());
	    model.addAttribute("searchPeriod", "최근 30일");
        
        
    }
    
    //w3c 
    private String getTagValue(String tag, Element element) {
        NodeList nlList = element.getElementsByTagName(tag);
        if (nlList != null && nlList.getLength() > 0) {
            Node node = nlList.item(0).getFirstChild();
            return node != null ? node.getNodeValue() : "";
        }
        return "";
    }
    
    
    //
    // 정확히 30일간의 날짜 생성 (YYYYMMDD 형식)
    private List<String> generateLast30Days() {
        List<String> dates = new ArrayList<>();
        Calendar cal = Calendar.getInstance();
        
        for (int i = 0; i < 30; i++) {
            int year = cal.get(Calendar.YEAR);
            int month = cal.get(Calendar.MONTH) + 1;
            int day = cal.get(Calendar.DAY_OF_MONTH);
            
            String dateStr = String.format("%04d%02d%02d", year, month, day);
            dates.add(dateStr);
            
            // 하루 전으로 이동
            cal.add(Calendar.DAY_OF_MONTH, -1);
        }
        
        return dates;
    }
    
    //
    // 특정 날짜의 아파트 데이터 수집
    private List<ItemDto> getApartmentDataForDate(String lawdCd, String dealYMD) throws Exception {
        List<ItemDto> dateItems = new ArrayList<>();
        int pageNo = 1;
        int numOfRows = 100;
        boolean hasMoreData = true;
        
        // 날짜에서 년월 추출 (YYYYMM)
        String yearMonth = dealYMD.substring(0, 6);
        
        while (hasMoreData) {
            String url = "https://apis.data.go.kr/1613000/RTMSDataSvcAptTradeDev/getRTMSDataSvcAptTradeDev"
                + "?serviceKey=" + "qp8wzF43OZMPUZ036wTUmZoWl58VwjS0g6iW3RilDc0JthVh4i9Oi7XLvXvEebyFgiB%2B1sSuZFKG3rz9bczHIw%3D%3D"
                + "&LAWD_CD=" + lawdCd
                + "&DEAL_YMD=" + yearMonth // API는 YYYYMM 형식만 지원
                + "&pageNo=" + pageNo
                + "&numOfRows=" + numOfRows;
            
            try {
                URL requestUrl = new URL(url);
                HttpURLConnection conn = (HttpURLConnection) requestUrl.openConnection();
                conn.setRequestMethod("GET");
                conn.setRequestProperty("Accept", "application/xml");

                int responseCode = conn.getResponseCode();
                
                if (responseCode >= 200 && responseCode < 300) {
                    BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"));
                    StringBuilder response = new StringBuilder();
                    String line;
                    while ((line = reader.readLine()) != null) {
                        response.append(line);
                    }
                    reader.close();
                    conn.disconnect();

                    // XML 파싱
                    DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
                    DocumentBuilder builder = factory.newDocumentBuilder();
                    InputSource is = new InputSource(new StringReader(response.toString()));
                    Document doc = builder.parse(is);
                    
                    NodeList items = doc.getElementsByTagName("item");
                    
                    if (items.getLength() == 0) {
                        hasMoreData = false;
                        break;
                    }
                    
                    // 각 아이템 처리
                    for (int i = 0; i < items.getLength(); i++) {
                        Element item = (Element) items.item(i);
                        ItemDto itemDto = parseApartmentItem(item);
                        if (itemDto != null) {
                            dateItems.add(itemDto);
                        }
                    }
                    
                    pageNo++;
                    Thread.sleep(200); // 페이지당 딜레이
                    
                } else {
                    hasMoreData = false;
                }
                
            } catch (Exception e) {
                System.out.println("날짜 " + dealYMD + " 처리 중 오류: " + e.getMessage());
                hasMoreData = false;
            }
        }
        
        return dateItems;
    }
    
    //
 // 아파트 아이템 파싱 (기존 코드를 메서드로 분리)
    private ItemDto parseApartmentItem(Element item) {
        try {
            // 기본 정보 추출
            String aptName = getTagValue("aptNm", item);
            String aptSeq = getTagValue("aptSeq", item);
            String buildYear = getTagValue("buildYear", item);
            String excluUseAr = getTagValue("excluUseAr", item);
            String floor = getTagValue("floor", item);
            
            // 위치 정보
            String sggCd = getTagValue("sggCd", item);
            String umdCd = getTagValue("umdCd", item);
            String umdNm = getTagValue("umdNm", item);
            String jibun = getTagValue("jibun", item);
            String bonbun = getTagValue("bonbun", item);
            String bubun = getTagValue("bubun", item);
            String roadNm = getTagValue("roadNm", item);
            String roadNmBonbun = getTagValue("roadNmBonbun", item);
            String roadNmBubun = getTagValue("roadNmBubun", item);
            String roadNmSggCd = getTagValue("roadNmSggCd", item);
            
            // 거래 정보
            String dealAmount = getTagValue("dealAmount", item);
            String dealYear = getTagValue("dealYear", item);
            String dealMonth = getTagValue("dealMonth", item);
            String dealDay = getTagValue("dealDay", item);
            String dealingGbn = getTagValue("dealingGbn", item);
            String estateAgentSggNm = getTagValue("estateAgentSggNm", item);
            
            // 기타 정보
            String landCd = getTagValue("landCd", item);
            String landLeaseholdGbn = getTagValue("landLeaseholdGbn", item);
            String buyerGbn = getTagValue("buyerGbn", item);
            String slerGbn = getTagValue("slerGbn", item);
            String cdealDay = getTagValue("cdealDay", item);
            String cdealType = getTagValue("cdealType", item);
            String rgstDate = getTagValue("rgstDate", item);
            String roadNmCd = getTagValue("roadNmCd", item);
            String roadNmSeq = getTagValue("roadNmSeq", item);
            String roadNmbCd = getTagValue("roadNmbCd", item);
            String aptDong = getTagValue("aptDong", item);
            
            // 주소 생성 및 좌표 가져오기
            String address = estateAgentSggNm + " " + umdNm + " " + jibun + " " + roadNm + " " + roadNmBonbun;
            String[] coordinates = KakaoGeoCoder(address, kakaopayapikey);
            String currentX = coordinates[0]; // 경도
            String currentY = coordinates[1]; // 위도
            
            return new ItemDto(
                aptName, aptSeq, buildYear, excluUseAr, floor, aptDong,
                sggCd, umdCd, umdNm, jibun, bonbun, bubun,
                roadNm, roadNmBonbun, roadNmBubun, roadNmSggCd,
                dealAmount, dealYear, dealMonth, dealDay, dealingGbn, estateAgentSggNm,
                landCd, landLeaseholdGbn, buyerGbn, slerGbn, cdealDay, cdealType, rgstDate,
                roadNmCd, roadNmSeq, roadNmbCd, currentX, currentY
            );
            
        } catch (Exception e) {
            System.out.println("아이템 파싱 중 오류: " + e.getMessage());
            return null;
        }
    }
    
    //
    // ✅ 아파트별로 그룹화 (좌측 사이드바용)
    private Map<String, List<ItemDto>> groupByApartment(List<ItemDto> allItems) {
        Map<String, List<ItemDto>> groups = new LinkedHashMap();
        
        for (ItemDto item : allItems) {
            String aptKey = item.getAptName() + "_" + item.getUmdNm(); // 아파트명 + 동명
            
            if (!groups.containsKey(aptKey)) {
                groups.put(aptKey, new ArrayList<>());
            }
            groups.get(aptKey).add(item);
        }
        
        // 각 아파트의 거래 이력을 날짜순으로 정렬 (최신순)
        for (List<ItemDto> apartmentDeals : groups.values()) {
            apartmentDeals.sort((a, b) -> {
                String dateA = a.getDealYear() + a.getDealMonth() + a.getDealDay();
                String dateB = b.getDealYear() + b.getDealMonth() + b.getDealDay();
                return dateB.compareTo(dateA); // 내림차순 (최신 → 과거)
            });
        }
        
        return groups;
    }
    
    
    //지도에 집중하면 더 나을까
    //주소로 위도 경도 찾기 api
    public String[] KakaoGeoCoder(String address, String kakaoRestApiKey) throws Exception{
    	apiurl="https://dapi.kakao.com/v2/local/search/address.json";
    	String query=URLEncoder.encode(address,"UTF-8");
    	URL url=new URL(apiurl+"?query="+query);
    
    	HttpURLConnection conn=(HttpURLConnection) url.openConnection();
    	conn.setRequestMethod("GET");
    	conn.setRequestProperty("Authorization", "KakaoAK " + kakaoRestApiKey);
        conn.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
        conn.setRequestProperty("KA", "sdk/1.0 os/web origin/http://localhost:8505");
        
        BufferedReader br=new BufferedReader(new InputStreamReader(
        		conn.getResponseCode()>=200 && conn.getResponseCode() <300 
        		? conn.getInputStream() : conn.getErrorStream(),"UTF-8"	));
        
        StringBuilder sb=new StringBuilder();
        String line;
        while((line = br.readLine()) !=null) sb.append(line);
        br.close();
        conn.disconnect();
        
        // json 파싱
        // JSON 파싱
        JSONObject json = new JSONObject(sb.toString());
        JSONArray documents = json.getJSONArray("documents");
        
        System.out.println("kakaoGeoCoder");
        
        if (documents.length() > 0) {
            JSONObject first = documents.getJSONObject(0);
            String x = first.getString("x");  // 경도
            String y = first.getString("y");  // 위도
            String addr = first.getString("address_name"); // 주소 문자열

            System.out.println("주소: " + addr);
            System.out.println("경도(x): " + x);
            System.out.println("위도(y): " + y);
            
            return new String[] {x,y};
        } else {
            System.out.println("검색 결과 없음");
            return new String[] {"126.9780", "37.5665"};
        }
      
    
    }
    
    
    // 위도경도로 행정구역코드(LAWD_CD) 가져오기
    public String getLawdCdByCoordinates(String latitude, String longitude, String kakaoRestApiKey) throws Exception {
        // 카카오 역지오코딩 API 사용
        apiurl = "https://dapi.kakao.com/v2/local/geo/coord2regioncode.json";
        URL url = new URL(apiurl + "?x=" + longitude + "&y=" + latitude);
        
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("GET");
        conn.setRequestProperty("Authorization", "KakaoAK " + kakaoRestApiKey);
        conn.setRequestProperty("KA", "sdk/1.0 os/web origin/http://localhost:8505");
        
        BufferedReader br = new BufferedReader(new InputStreamReader(
                conn.getResponseCode() >= 200 && conn.getResponseCode() < 300
                        ? conn.getInputStream() : conn.getErrorStream(), "UTF-8"));
        
        StringBuilder sb = new StringBuilder();
        String line;
        while ((line = br.readLine()) != null) sb.append(line);
        br.close();
        conn.disconnect();
        
        // JSON 파싱
        JSONObject json = new JSONObject(sb.toString());
        JSONArray documents = json.getJSONArray("documents");
        
        if (documents.length() > 0) {
            for (int i = 0; i < documents.length(); i++) {
                JSONObject doc = documents.getJSONObject(i);
                String regionType = doc.getString("region_type");
                
                // 법정동 정보 찾기
                if ("B".equals(regionType)) { // B = 법정동
                    String region1depthName = doc.getString("region_1depth_name"); // 시도
                    String region2depthName = doc.getString("region_2depth_name"); // 시군구
                    String code = doc.getString("code"); // 행정구역코드
                    
                    System.out.println("시도: " + region1depthName);
                    System.out.println("시군구: " + region2depthName);
                    System.out.println("행정구역코드: " + code);
                    
                    // 앞 5자리가 LAWD_CD
                    String lawdCd = code.substring(0, 5);
                    System.out.println("LAWD_CD: " + lawdCd);
                    
                    return lawdCd;
                }
            }
        }
        
        System.out.println("행정구역 정보를 찾을 수 없음 - 기본값 사용");
        return "11110"; // 기본값 (종로구)
    }
}