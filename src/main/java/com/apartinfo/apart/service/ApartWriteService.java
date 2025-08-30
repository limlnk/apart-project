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
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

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
import com.apartinfo.apart.dto.ApartOrderDto;

public class ApartWriteService implements ApartServiceInter {

    private ApartIDao apartIDao;
    private String serviceKey = "qp8wzF43OZMPUZ036wTUmZoWl58VwjS0g6iW3RilDc0JthVh4i9Oi7XLvXvEebyFgiB%2B1sSuZFKG3rz9bczHIw%3D%3D";
    
    // 오류 목록 저장
    private List<ErrorInfo> errorList = new ArrayList<>();
    
    // 전국 모든 시군구 코드 (LAWD_CD 앞 5자리)
    private final String[] ALL_LAWD_CODES = {
			/*
			 * // 서울특별시 "11110", "11140", "11170", "11200", "11215", "11230", "11260",
			 * "11290", "11305", "11320", "11350", "11380", "11410", "11440", "11470",
			 * "11500", "11530", "11545", "11560", "11590", "11620", "11650", "11680",
			 * "11710", "11740",
			 * 
			 * // 부산광역시 "26110", "26140", "26170", "26200", "26230", "26260", "26290",
			 * "26320", "26350", "26380", "26410", "26440", "26470", "26500", "26530",
			 * "26710",
			 * 
			 * // 대구광역시 "27110", "27140", "27170", "27200", "27230", "27260", "27290",
			 * "27710",
			 * 
			 * // 인천광역시 "28110", "28140", "28177", "28185", "28200", "28237", "28245",
			 * "28260", "28710", "28720",
			 * 
			 * // 광주광역시 "29110", "29140", "29155", "29170", "29200",
			 * 
			 * // 대전광역시 "30110", "30140", "30170", "30200", "30230",
			 * 
			 * // 울산광역시 "31110", "31140", "31170", "31200", "31710",
			 * 
			 * // 세종특별자치시 "36110",
			 * 
			 * // 경기도 (주요 시군구만 일부 포함 - 실제로는 31개 시군 모두 포함해야 함) "41110", "41130", "41150",
			 * "41170", "41190", "41210", "41220", "41250", "41270", "41280", "41290",
			 * "41310", "41360", "41370", "41390", "41410", "41430", "41450", "41460",
			 * "41480", "41500", "41550", "41570", "41590", "41610", "41630", "41650",
			 * "41670", "41800", "41820", "41830"
			 */
        // 강원도, 충청북도, 충청남도, 전라북도, 전라남도, 경상북도, 경상남도, 제주도 등 추가 필요
    		
    };

    public ApartWriteService(ApartIDao apartIDao) {
        this.apartIDao = apartIDao;
    }

    @Override
    public void execute(Model model) {
        System.out.println("=== 전국 아파트 실거래가 데이터 수집 시작 ===");
        
        int totalSavedCount = 0;
        int totalDuplicateCount = 0;
        int totalErrorCount = 0;
        
        
        // // 오류 목록 초기화
        errorList.clear();
        
        
        // 최근 1개월 기간 설정 (2025-07-25 ~ 2025-08-25)
        List<String> targetMonths = getRecentMonths();
        
        // ✅ 전체 진행상황 추적
        int totalRegions = ALL_LAWD_CODES.length;
        int totalMonths = targetMonths.size();
        int totalTasks = totalRegions * totalMonths;
        int currentTask = 0;
        
        System.out.println("📋 수집 계획: " + totalRegions + "개 지역 × " + totalMonths + "개월 = " + totalTasks + "개 작업");
        
        for (String lawdCd : ALL_LAWD_CODES) {
            System.out.println("\n📍 지역코드: " + lawdCd + " 처리 시작");
            
            for (String dealYmd : targetMonths) {
                currentTask++;
                try {
                    System.out.println("⏳ 진행률: " + currentTask + "/" + totalTasks + " (" + 
                                     String.format("%.1f", (currentTask * 100.0 / totalTasks)) + "%)");
                    
                    CollectionResult result = collectDataForRegionAndMonth(lawdCd, dealYmd);
                    totalSavedCount += result.savedCount;
                    totalDuplicateCount += result.duplicateCount;
                    
                    System.out.println("  📅 " + dealYmd + " - 저장: " + result.savedCount + 
                                     "건, 중복: " + result.duplicateCount + "건");
                    
                    // 중간 통계 출력 (오류 요약 포함)
                    if (currentTask % 10 == 0) {
                        System.out.println("📊 중간 집계: 저장 " + totalSavedCount + "건, 중복 " + totalDuplicateCount + 
                                         "건, 오류 " + errorList.size() + "건");
                        
                        // 최근 오류 3건 출력
                        if (!errorList.isEmpty()) {
                            System.out.println("🚨 최근 오류 현황:");
                            int startIdx = Math.max(0, errorList.size() - 3);
                            for (int i = startIdx; i < errorList.size(); i++) {
                                System.out.println("  " + (i+1) + ". " + errorList.get(i).toString());
                            }
                        }
                    }
                    
                    // API 호출 제한을 위한 딜레이 (1초)
                    Thread.sleep(1000);
                    
                } catch (Exception e) {
                	
                	// ✅ 오류 정보 저장
                    ErrorInfo errorInfo = new ErrorInfo(lawdCd, dealYmd, e);
                    errorList.add(errorInfo);
                    
                    totalErrorCount++;
                    System.err.println("❌ 오류 발생 [" + lawdCd + "-" + dealYmd + "]: " + e.getMessage());
                    e.printStackTrace();
                    
                    // 심각한 오류 시 계속 진행할지 확인
                    if (e instanceof RuntimeException && e.getMessage().contains("저장 실패")) {
                        System.err.println("🚨 치명적 오류 - 수집 중단");
                        break;
                    }
                }
            }
        }
        
        // ✅ 오류 상세 요약 출력
        if (!errorList.isEmpty()) {
            System.out.println("\n" + "=".repeat(50));
            System.out.println("🚨 오류 상세 내역 (" + errorList.size() + "건)");
            System.out.println("=".repeat(50));
            
            // 오류 유형별 통계
            Map<String, Long> errorTypeCount = errorList.stream()
                .collect(Collectors.groupingBy(e -> e.errorType, Collectors.counting()));
            
            System.out.println("📊 오류 유형별 통계:");
            errorTypeCount.forEach((type, count) -> 
                System.out.println("  - " + type + ": " + count + "건"));
            
            System.out.println("\n📋 오류 상세 목록:");
            for (int i = 0; i < errorList.size(); i++) {
                ErrorInfo error = errorList.get(i);
                System.out.println(String.format("%3d. [%s-%s] %s", 
                    i+1, error.lawdCd, error.dealYmd, error.errorType));
                System.out.println("     메시지: " + error.errorMessage);
                System.out.println("     위치: " + error.stackTrace);
                System.out.println();
            }
            
            // 가장 많이 발생한 오류 지역 분석
            Map<String, Long> errorRegionCount = errorList.stream()
                .collect(Collectors.groupingBy(e -> e.lawdCd, Collectors.counting()));
            
            if (errorRegionCount.size() > 1) {
                System.out.println("🗺️ 오류 발생 지역별 통계:");
                errorRegionCount.entrySet().stream()
                    .sorted(Map.Entry.<String, Long>comparingByValue().reversed())
                    .forEach(entry -> 
                        System.out.println("  - 지역코드 " + entry.getKey() + ": " + entry.getValue() + "건"));
            }
            
        } else {
            System.out.println("✅ 모든 작업이 성공적으로 완료되었습니다!");
        }
        
        //출력
        System.out.println("\n=== 전국 데이터 수집 완료 ===");
        System.out.println("🎯 전체 저장: " + totalSavedCount + "건");
        System.out.println("🔄 전체 중복: " + totalDuplicateCount + "건");
        System.out.println("❌ 전체 오류: " + totalErrorCount + "건");
        System.out.println("📊 총 처리: " + (totalSavedCount + totalDuplicateCount) + "건");
        
        model.addAttribute("totalSaved", totalSavedCount);
        model.addAttribute("totalDuplicate", totalDuplicateCount);
        model.addAttribute("totalError", totalErrorCount);
        model.addAttribute("totalProcessed", totalSavedCount + totalDuplicateCount);
        model.addAttribute("success", true);
    }
    
    /**
     * 현재 날짜 기준으로 실제 데이터가 존재하는 기간 자동 계산
     */
    private List<String> getRecentMonths() {
        List<String> months = new ArrayList<>();
        
        // 현재 날짜에서 3개월 전부터 6개월 전까지 (신고 지연 고려)
        LocalDate now = LocalDate.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMM");
        
        // 3~8개월 전 데이터 (실거래 신고 지연 고려)
        for (int i = 3; i <= 8; i++) {
            LocalDate targetMonth = now.minusMonths(i);
            months.add(targetMonth.format(formatter));
        }
        
        System.out.println("📅 수집 대상 기간: " + months);
        return months;
    }
    
    /**
     * 특정 지역, 특정 월의 데이터 수집 (페이징 처리 개선)
     */
    private CollectionResult collectDataForRegionAndMonth(String lawdCd, String dealYmd) throws Exception {
        int savedCount = 0;
        int duplicateCount = 0;
        int pageNo = 1;
        final int numOfRows = 1000; // API 최대 1000건
        int totalCount = -1; // 전체 데이터 개수
        int processedCount = 0; // 처리된 데이터 개수
        
        System.out.println("🔍 [" + lawdCd + "-" + dealYmd + "] 데이터 수집 시작");
        
        while (true) {
            String url = buildApiUrl(lawdCd, dealYmd, pageNo, numOfRows);
            System.out.println("📡 API 호출: 페이지 " + pageNo + " (" + url + ")");
            
            // API 호출 및 XML 파싱
            String xmlResponse = callApi(url);
            Document doc = parseXml(xmlResponse);
            
            // ✅ API 응답 상태 확인 (수정)
            NodeList resultCodeNodes = doc.getElementsByTagName("resultCode");
            if (resultCodeNodes.getLength() > 0) {
                String resultCode = resultCodeNodes.item(0).getTextContent();
                NodeList resultMsgNodes = doc.getElementsByTagName("resultMsg");
                String resultMsg = resultMsgNodes.getLength() > 0 ? resultMsgNodes.item(0).getTextContent() : "알 수 없는 오류";
                
                // 🔧 수정: "00" 또는 "000" 모두 정상으로 처리
                if (!"00".equals(resultCode) && !"000".equals(resultCode)) {
                    System.out.println("❌ API 오류: " + resultCode + " - " + resultMsg);
                    break;
                } else {
                    System.out.println("✅ API 정상 응답: " + resultCode + " - " + resultMsg);
                }
            }
            
            // ✅ 전체 데이터 개수 확인 (첫 페이지에서만)
            if (totalCount == -1) {
                NodeList totalCountNodes = doc.getElementsByTagName("totalCount");
                if (totalCountNodes.getLength() > 0) {
                    totalCount = Integer.parseInt(totalCountNodes.item(0).getTextContent());
                    System.out.println("📊 총 데이터 개수: " + totalCount + "건");
                }
            }
            
            NodeList items = doc.getElementsByTagName("item");
            int currentPageItems = items.getLength();
            
            // ✅ 첫 번째 지역에서 XML 응답 구조 확인 (디버깅)
            if (lawdCd.equals("11110") && pageNo == 1) {
                System.out.println("🔍 XML 응답 샘플:");
                System.out.println(xmlResponse.length() > 1000 ? xmlResponse.substring(0, 1000) + "..." : xmlResponse);
            }
            
            System.out.println("📄 " + pageNo + "페이지: " + currentPageItems + "건 처리 중...");
            
            if (currentPageItems == 0) {
                System.out.println("❗ " + pageNo + "페이지에서 데이터 없음 - 종료");
                break;
            }
            
            // 각 거래 내역 처리
            for (int i = 0; i < items.getLength(); i++) {
                Element item = (Element) items.item(i);
                
                try {
                    // 아파트 정보 생성/조회
                    ApartDto apartDto = createApartDto(item);
                    Long apartId = getOrCreateApartId(apartDto);
                    
                    // 거래 내역 생성
                    ApartOrderDto orderDto = createApartOrderDto(item, apartId);
                    
					/*
					 * // 거래 내역 저장 apartIDao.apart_order_write(orderDto); savedCount++;
					 * processedCount++;
					 */
                } catch (DuplicateKeyException e) {
                    duplicateCount++;
                    processedCount++;
                } catch (Exception e) {
                    System.err.println("데이터 처리 오류 [" + (i+1) + "번째]: " + e.getMessage());
                }
            }
            
            pageNo++;
            
            // ✅ 종료 조건 개선
            // 1. 현재 페이지에서 가져온 데이터가 numOfRows보다 적으면 마지막 페이지
            if (currentPageItems < numOfRows) {
                System.out.println("✅ 마지막 페이지 도달 (현재 페이지 데이터: " + currentPageItems + "건)");
                break;
            }
            
            // 2. totalCount가 있으면 전체 개수 기준으로 확인
            if (totalCount > 0 && processedCount >= totalCount) {
                System.out.println("✅ 전체 데이터 처리 완료 (" + processedCount + "/" + totalCount + ")");
                break;
            }
            
            // 3. 안전장치: 페이지가 너무 많으면 중단
            if (pageNo > 100) { // 최대 100페이지 (10만건)
                System.out.println("⚠️ 최대 페이지 제한 도달 - 중단");
                break;
            }
            
            // 페이지당 처리 후 잠시 대기 (API 호출 제한)
            Thread.sleep(1000);
        }
        
        System.out.println("🔍 [" + lawdCd + "-" + dealYmd + "] 완료 - 총 " + pageNo + "페이지 처리");
        
        return new CollectionResult(savedCount, duplicateCount);
    }
    /**
     * API URL 생성
     */
    private String buildApiUrl(String lawdCd, String dealYmd, int pageNo, int numOfRows) {
        return "https://apis.data.go.kr/1613000/RTMSDataSvcAptTradeDev/getRTMSDataSvcAptTradeDev"
                + "?serviceKey=" + serviceKey
                + "&LAWD_CD=" + lawdCd
                + "&DEAL_YMD=" + dealYmd
                + "&pageNo=" + pageNo
                + "&numOfRows=" + numOfRows;
    }
    
    /**
     * API 호출
     */
    private String callApi(String urlStr) throws Exception {
        URL url = new URL(urlStr);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        
        conn.setRequestMethod("GET");
        conn.setRequestProperty("Accept", "application/xml");
        
        int responseCode = conn.getResponseCode();
        BufferedReader reader;
        
        if (responseCode >= 200 && responseCode < 300) {
            reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"));
        } else {
            reader = new BufferedReader(new InputStreamReader(conn.getErrorStream(), "UTF-8"));
            throw new Exception("API 호출 실패: " + responseCode);
        }
        
        StringBuilder response = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) {
            response.append(line);
        }
        
        reader.close();
        conn.disconnect();
        
        return response.toString();
    }
    
    /**
     * XML 파싱
     */
    private Document parseXml(String xmlString) throws Exception {
        DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
        DocumentBuilder builder = factory.newDocumentBuilder();
        InputSource is = new InputSource(new StringReader(xmlString));
        return builder.parse(is);
    }
    
    /**
     * ApartDto 생성
     */
    private ApartDto createApartDto(Element item) {
        ApartDto apartDto = new ApartDto();
        
        apartDto.setAptNm(getTagValue("aptNm", item));
        apartDto.setAptSeq(getTagValue("aptSeq", item));
        apartDto.setBuildYear(Integer.parseInt(getTagValue("buildYear", item)));
        apartDto.setBonbun(getTagValue("bonbun", item));
        apartDto.setBubun(getTagValue("bubun", item));
        apartDto.setJibun(getTagValue("jibun", item));
        apartDto.setLandCd(getTagValue("landCd", item));
        apartDto.setLandLeaseholdGbn(getTagValue("landLeaseholdGbn", item));
        apartDto.setRoadNm(getTagValue("roadNm", item));
        apartDto.setRoadNmBonbun(getTagValue("roadNmBonbun", item));
        apartDto.setRoadNmBubun(getTagValue("roadNmBubun", item));
        apartDto.setRoadNmCd(getTagValue("roadNmCd", item));
        apartDto.setRoadNmSeq(getTagValue("roadNmSeq", item));
        apartDto.setRoadNmSggCd(getTagValue("roadNmSggCd", item));
        apartDto.setRoadNmbCd(getTagValue("roadNmbCd", item));
        apartDto.setSggCd(getTagValue("sggCd", item));
        apartDto.setUmdCd(getTagValue("umdCd", item));
        apartDto.setUmdNm(getTagValue("umdNm", item));
        
        return apartDto;
    }
    
    /**
     * ApartOrderDto 생성
     */
    private ApartOrderDto createApartOrderDto(Element item, Long apartId) {
        ApartOrderDto orderDto = new ApartOrderDto();
        
        orderDto.setApart_id(apartId);
        orderDto.setDealAmount(getTagValue("dealAmount", item));
        orderDto.setDealYear(Integer.parseInt(getTagValue("dealYear", item)));
        orderDto.setDealMonth(Integer.parseInt(getTagValue("dealMonth", item)));
        orderDto.setDealDay(Integer.parseInt(getTagValue("dealDay", item)));
        orderDto.setFloor(getTagValue("floor", item));
        orderDto.setExcluUseAr(new BigDecimal(getTagValue("excluUseAr", item)));
        orderDto.setBuyerGbn(getTagValue("buyerGbn", item));
        orderDto.setSlerGbn(getTagValue("slerGbn", item));
        orderDto.setEstateAgentSggNm(getTagValue("estateAgentSggNm", item));
        
        return orderDto;
    }
    
    /**
     * 아파트 ID 조회/생성 (디버깅 강화)
     */
    private Long getOrCreateApartId(ApartDto apartDto) {
        String aptSeq = apartDto.getAptSeq();
        System.out.println("🔍 아파트 검색: " + aptSeq + " (" + apartDto.getAptNm() + ")");
        Long apartId=null;
		/* Long apartId = apartIDao.apart_select_by_apart_seq(aptSeq); */
        System.out.println("🔍 검색 결과: " + apartId);
        
        if (apartId == null) {
            try {
				/*
				 * // 아파트 저장 apartIDao.apart_write(apartDto); apartId = apartDto.getApart_id();
				 */
                if (apartId == null) {
                    throw new RuntimeException("아파트 저장 후 ID가 null입니다.");
                }
                
                System.out.println("🏗️ 새 아파트 생성: " + apartDto.getAptNm() + " (ID: " + apartId + ")");
				/*
				 * // ✅ 저장 즉시 확인 Long verifyId = apartIDao.apart_select_by_apart_seq(aptSeq); if
				 * (verifyId == null || !verifyId.equals(apartId)) { throw new
				 * RuntimeException("아파트 저장 검증 실패: " + verifyId + " vs " + apartId); }
				 */
                
            } catch (Exception e) {
                System.err.println("❌ 아파트 저장 오류: " + e.getMessage());
                throw e;
            }
        } else {
            System.out.println("♻️ 기존 아파트 사용: " + apartDto.getAptNm() + " (ID: " + apartId + ")");
        }
        
        return apartId;
    }
    
    /**
     * XML 태그 값 추출
     */
    private String getTagValue(String tag, Element element) {
        NodeList nlList = element.getElementsByTagName(tag);
        if (nlList != null && nlList.getLength() > 0) {
            org.w3c.dom.Node node = nlList.item(0).getFirstChild();
            return node != null ? node.getNodeValue() : "";
        }
        return "";
    }
    
    /**
     * 수집 결과 클래스
     */
    private static class CollectionResult {
        final int savedCount;
        final int duplicateCount;
        
        CollectionResult(int savedCount, int duplicateCount) {
            this.savedCount = savedCount;
            this.duplicateCount = duplicateCount;
        }
    }
    
    
    // 오류 정보를 저장할 클래스
    private static class ErrorInfo {
        final String lawdCd;
        final String dealYmd;
        final String errorType;
        final String errorMessage;
        final String stackTrace;
        final long timestamp;
        
        ErrorInfo(String lawdCd, String dealYmd, Exception e) {
            this.lawdCd = lawdCd;
            this.dealYmd = dealYmd;
            this.errorType = e.getClass().getSimpleName();
            this.errorMessage = e.getMessage();
            this.stackTrace = getFirstStackTrace(e);
            this.timestamp = System.currentTimeMillis();
        }
        
        private String getFirstStackTrace(Exception e) {
            StackTraceElement[] traces = e.getStackTrace();
            return traces.length > 0 ? traces[0].toString() : "No stack trace";
        }
        
        @Override
        public String toString() {
            return String.format("[%s-%s] %s: %s (%s)", 
                lawdCd, dealYmd, errorType, errorMessage, stackTrace);
        }
    }
    
}