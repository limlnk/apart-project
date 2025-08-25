package com.apartinfo.apart.service;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.StringReader;
import java.math.BigDecimal;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;

import org.json.JSONArray;
import org.json.JSONObject;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.ui.Model;
import org.w3c.dom.Document;
import org.w3c.dom.NodeList;
import org.w3c.dom.Node;
import org.w3c.dom.Element;
import org.xml.sax.InputSource;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartDto;
import com.apartinfo.apart.dto.ApartOrderDto;
import com.apartinfo.apart.dto.ItemDto;
import com.fasterxml.jackson.databind.ObjectMapper;

import jakarta.servlet.http.HttpServletRequest;

public class ApartHomeService implements ApartServiceInter {

    private ApartIDao apartIDao;
    
    private String url;
    private String apiurl;
    private String kakaomapapikey="d1b3416f07275e5515d6e5f5f3fdb500";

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
		// 역지오 코딩
		try {
			lawdCd=getLawdCdByCoordinates(latitude, longitude, kakaomapapikey);
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		
		
        
        url = "https://apis.data.go.kr/1613000/RTMSDataSvcAptTradeDev/getRTMSDataSvcAptTradeDev"
            + "?serviceKey="
            + "qp8wzF43OZMPUZ036wTUmZoWl58VwjS0g6iW3RilDc0JthVh4i9Oi7XLvXvEebyFgiB%2B1sSuZFKG3rz9bczHIw%3D%3D"
            + "&LAWD_CD="+lawdCd
            + "&DEAL_YMD="
            + "202112"
            + "&pageNo="
            + "1"
            + "&numOfRows="
            + "100";

        try {
            // URL 객체로 만들기
            URL requestUrl = new URL(url);
            HttpURLConnection conn = (HttpURLConnection) requestUrl.openConnection();
            
            // HTTP 요청 설정 (선택사항이지만 권장)
            conn.setRequestMethod("GET");
            conn.setRequestProperty("Accept", "application/xml");

            int responseCode = conn.getResponseCode();
            System.out.println("Response Code: " + responseCode);

            BufferedReader reader = null;
            if (responseCode >= 200 && responseCode < 300) {
                reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"));
                System.out.println("응답이 성공했습니다.");
            } else {
                // 오류 스트림에서 읽기
                reader = new BufferedReader(new InputStreamReader(conn.getErrorStream(), "UTF-8"));
                System.out.println("응답이 실패했습니다.");
            }

            String line;
            StringBuilder response = new StringBuilder();
            while ((line = reader.readLine()) != null) {
                response.append(line);
                response.append(System.lineSeparator()); // 줄바꿈 추가 (선택사항)
                
            }
   
            reader.close();
            conn.disconnect();

            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance(); // ✅ 이렇게 해야 함
            DocumentBuilder builder=factory.newDocumentBuilder();
            InputSource is=new InputSource(new StringReader(response.toString()));
            Document doc=builder.parse(is);
            
            NodeList items=doc.getElementsByTagName("item");
            
            
            ArrayList<ItemDto> itemlist=new ArrayList<>();
            
            
            //중복 거래내역 검증
            int savedCount=0;
            int duplicateCount=0;
            
            
            for (int i = 0; i < items.getLength(); i++) {
                Element item = (Element) items.item(i);

                // 아파트 기본 정보
                String aptName = getTagValue("aptNm", item);
                String aptSeq = getTagValue("aptSeq", item);
                String buildYear = getTagValue("buildYear", item);
                String excluUseAr = getTagValue("excluUseAr", item);
                String floor = getTagValue("floor", item);
                
                // 위치 정보 (지번)
                String sggCd = getTagValue("sggCd", item);
                String umdCd = getTagValue("umdCd", item);
                String umdNm = getTagValue("umdNm", item);
                String jibun = getTagValue("jibun", item);
                String bonbun = getTagValue("bonbun", item);
                String bubun = getTagValue("bubun", item);
                
                // 위치 정보 (도로명)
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
                
                //위치 정보 (지번)
                System.out.println("sggCd:"+sggCd);
                System.out.println("umdCd:"+umdCd);
                System.out.println("umdNm:"+ umdNm);
                System.out.println("jibun"+jibun);
                System.out.println("bonbun:"+bonbun);
                System.out.println("bubun:"+bubun);
                
                //위치 정보 (도로명)
                System.out.println("roadNm:"+roadNm);
                System.out.println("roadNmBonbun:"+roadNmBonbun);
                System.out.println("roadNmBubun: "+roadNmBubun);
                System.out.println("roadNmSggCd:"+roadNmSggCd);
                
                
                //decimal
                BigDecimal decimalExcluUseAr=new BigDecimal(excluUseAr);
                
                
                System.out.println("주소: "+estateAgentSggNm+" " +umdNm+" "+" "+jibun+ " "+roadNm+" "+roadNmBonbun);
                System.out.println("아파트 정보:"+aptName+" "+buildYear+" "+" "+excluUseAr+" "+floor);
                
                String address=estateAgentSggNm+" "+umdNm+" "+jibun+" "+roadNm+" "+roadNmBonbun;
                String apartinfo=aptName+" "+buildYear+" "+excluUseAr+" "+floor; 
                
                // ✅ 각 아파트마다 독립적인 좌표 변수 사용
                String[] coordinates = KakaoGeoCoder(address, kakaomapapikey);
                String currentX = coordinates[0]; // 경도
                String currentY = coordinates[1]; // 위도
                
                
                System.out.println("==== ITEM " + (i+1) + " ====");
                System.out.println("🏢 [아파트 정보]");
                System.out.println("  아파트명: " + aptName);
                System.out.println("  아파트 일련번호: " + aptSeq);
                System.out.println("  건축연도: " + buildYear + "년");
                System.out.println("  전용면적: " + excluUseAr + "㎡");
                System.out.println("  층수: " + floor + "층");
                System.out.println("  동: " + (aptDong.isEmpty() ? "정보없음" : aptDong));
                
                System.out.println("📍 [위치 정보]");
                System.out.println("  지역: " + estateAgentSggNm);
                System.out.println("  읍면동: " + umdNm);
                System.out.println("  지번: " + jibun + 
                    (bonbun.isEmpty() ? "" : "-" + bonbun) + 
                    (bubun.isEmpty() || bubun.equals("0000") ? "" : "-" + bubun));
                System.out.println("  도로명: " + roadNm + " " + roadNmBonbun + 
                    (roadNmBubun.isEmpty() || roadNmBubun.equals("00000") ? "" : "-" + roadNmBubun));
                System.out.println("  시군구코드: " + sggCd);
                System.out.println("  읍면동코드: " + umdCd);
                
                System.out.println("💰 [거래 정보]");
                System.out.println("  거래금액: " + dealAmount + "만원");
                System.out.println("  거래일: " + dealYear + "년 " + dealMonth + "월 " + dealDay + "일");
                System.out.println("  거래구분: " + dealingGbn);
                
                System.out.println("📋 [상세 정보]");
                System.out.println("  토지코드: " + landCd);
                System.out.println("  토지임대차구분: " + (landLeaseholdGbn.equals("N") ? "일반소유" : landLeaseholdGbn));
                System.out.println("  구매자구분: " + (buyerGbn.isEmpty() ? "정보없음" : buyerGbn));
                System.out.println("  판매자구분: " + (slerGbn.isEmpty() ? "정보없음" : slerGbn));
                System.out.println("  해제사유발생일: " + (cdealDay.isEmpty() ? "정보없음" : cdealDay));
                System.out.println("  해제여부: " + (cdealType.isEmpty() ? "정보없음" : cdealType));
                System.out.println("  등기일자: " + (rgstDate.isEmpty() ? "정보없음" : rgstDate));
                
                System.out.println("----------------------");
                
                
                
                //ApartDto에 추가                
                /*ArrayList<ApartDto> apartlist=new ArrayList<>();*/
                ApartDto apartDto=new ApartDto();
                apartDto.setAptNm(aptName);
                apartDto.setAptSeq(aptSeq);
                apartDto.setBuildYear(Integer.parseInt(buildYear));
                apartDto.setBonbun(bonbun);
                apartDto.setBubun(bubun);
                apartDto.setJibun(jibun);
                apartDto.setLandCd(landCd);
                apartDto.setLandLeaseholdGbn(landLeaseholdGbn);
                apartDto.setRoadNm(roadNm);
                apartDto.setRoadNmBonbun(roadNmBonbun);  // ✅ 추가
                apartDto.setRoadNmBubun(roadNmBubun);
                apartDto.setRoadNmSeq(roadNmSeq);
                apartDto.setRoadNmbCd(roadNmbCd);        // ✅ 추가
                apartDto.setRoadNmCd(roadNmCd);
                apartDto.setSggCd(sggCd);                // ✅ roadNmSggCd -> sggCd로 수정
                apartDto.setUmdCd(umdCd);
                apartDto.setUmdNm(umdNm);
 
                
                // 2. 아파트 생성
                Long apart_id=getOrCreateApartId(apartDto);
                
                //ApartOrderDto에 추가
                ApartOrderDto apartOrderDto=new ApartOrderDto();
                apartOrderDto.setApart_id(apart_id);
                apartOrderDto.setDealAmount(dealAmount);
                apartOrderDto.setDealYear(Integer.parseInt(dealYear));
                apartOrderDto.setDealMonth(Integer.parseInt(dealMonth));
                apartOrderDto.setDealDay(Integer.parseInt(dealDay));
                apartOrderDto.setFloor(floor);
                apartOrderDto.setExcluUseAr(decimalExcluUseAr);
                apartOrderDto.setBuyerGbn(buyerGbn);
                apartOrderDto.setSlerGbn(slerGbn);
                apartOrderDto.setEstateAgentSggNm(estateAgentSggNm);
                
                // 3.아파트 거래 내역 생성
                //apartIDao.apart_Order_write(apartOrderDto);

                
                // 3.아파트 거래 내역 생성
	            try {
	            	apartIDao.apart_order_write(apartOrderDto);
	            	savedCount++;
	            }catch(DuplicateKeyException e) {
	            	duplicateCount++;
	            }
                
                // ItemDto에 모든 정보 추가
                itemlist.add(new ItemDto(
                    aptName,           // 아파트명
                    aptSeq,            // 아파트일련번호
                    buildYear,         // 건축연도
                    excluUseAr,        // 전용면적
                    floor,             // 층수
                    aptDong,           // 동
                    sggCd,             // 시군구코드
                    umdCd,             // 읍면동코드
                    umdNm,             // 읍면동명
                    jibun,             // 지번
                    bonbun,            // 본번
                    bubun,             // 부번
                    roadNm,            // 도로명
                    roadNmBonbun,      // 도로명본번
                    roadNmBubun,       // 도로명부번
                    roadNmSggCd,       // 도로명시군구코드
                    dealAmount,        // 거래금액
                    dealYear,          // 거래년도
                    dealMonth,         // 거래월
                    dealDay,           // 거래일
                    dealingGbn,        // 거래구분
                    estateAgentSggNm,  // 중개업소시군구명
                    landCd,            // 토지코드
                    landLeaseholdGbn,  // 토지임대차구분
                    buyerGbn,          // 구매자구분
                    slerGbn,           // 판매자구분
                    cdealDay,          // 해제사유발생일
                    cdealType,         // 해제여부
                    rgstDate,          // 등기일자
                    roadNmCd,          // 도로명코드
                    roadNmSeq,         // 도로명일련번호
                    roadNmbCd,         // 도로명지상지하코드
                    
                    currentX,			//경도
                    currentY			//위도
                ));
                
             
            }
            System.out.println("저장: "+savedCount+"건, 중복: "+duplicateCount+"건");
            
            // 1.db에 아파트 apart 정보를 저장
            
            
            
            // 2.db에 아파트 매매 거래내역 apart_order 정보를 저장
          
            	
        
            // 전체 응답을 출력
            System.out.println("API Response:");
            System.out.println(response.toString());

            model.addAttribute("itemlist",itemlist);
            model.addAttribute("success", true);
            model.addAttribute("response",response.toString());

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "API 호출 중 오류가 발생했습니다: " + e.getMessage());
            model.addAttribute("success", false);
        }
    }
    
    //중복체크
    private Long getOrCreateApartId(ApartDto apartDto) {
    	
    	
    	
    	Long apart_id=apartIDao.apart_select_by_apart_seq(apartDto.getAptSeq());

    	if(apart_id==null) {
    		apartIDao.apart_write(apartDto);
    		Long newApartId=apartDto.getApart_id();
    		System.out.println("새 아파트 생성:"+apartDto.getAptNm()+" (ID: "+newApartId+")");
    		return newApartId;
    	}else {
    		System.out.println("이미 존재하는 아파트입니다.");
    		return apart_id;
    	}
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