package com.apartinfo.apart.controller;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.DataFormatter;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.json.JSONArray;
import org.json.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartDto;
import com.apartinfo.apart.dto.ApartDto;
import com.apartinfo.apart.dto.ApartOrderDto;
import com.apartinfo.apart.service.ApartChartService;
import com.apartinfo.apart.service.ApartDetailService;
import com.apartinfo.apart.service.ApartGraphService;
import com.apartinfo.apart.service.ApartHomeService;
import com.apartinfo.apart.service.ApartMapService;
import com.apartinfo.apart.service.ApartNoticeBoardService;
import com.apartinfo.apart.service.ApartRankService;
import com.apartinfo.apart.service.ApartServiceInter;
import com.apartinfo.apart.service.ApartWrite2Service;
import com.apartinfo.apart.service.ApartWriteExcelService;
import com.apartinfo.apart.service.ApartWriteService;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class ApartController {

	@Autowired
	private ApartIDao apartIDao;
	
	private ApartServiceInter apartServiceInter;
	
	@RequestMapping("/home")
	public String home(HttpServletRequest request,Model model) {
		
		model.addAttribute("request",request);
		apartServiceInter=new ApartHomeService(apartIDao);
		apartServiceInter.execute(model);
		
		return "/home";
	}
	
	@RequestMapping("/map")
	public String map(HttpServletRequest request,Model model) {
		
		model.addAttribute("request",request);
		apartServiceInter=new ApartMapService(apartIDao);
		apartServiceInter.execute(model);
		
		return "map";
	}
	
	@RequestMapping("/chart")
	public String chart(HttpServletRequest request,Model model) {
		
		model.addAttribute("request",request);
		apartServiceInter=new ApartChartService(apartIDao);
		apartServiceInter.execute(model);
		
		return "chart";
	}
	
	@RequestMapping("/graph")
	public String graph(HttpServletRequest request,Model model) {
		
		model.addAttribute("request",request);
		apartServiceInter=new ApartGraphService(apartIDao);
		apartServiceInter.execute(model);
		
		return "graph";
	}
	
	//순위분석
	@RequestMapping("/rank")
	public String rank(HttpServletRequest request,Model model) {
		
		model.addAttribute("request",request);
		apartServiceInter=new ApartRankService(apartIDao);
		apartServiceInter.execute(model);
		return "rank";
	}
	
	@RequestMapping("/noticeboard")
	public String noticeboard(HttpServletRequest request,Model model) {
		
		model.addAttribute("request",request);
		apartServiceInter=new ApartNoticeBoardService(apartIDao);
		apartServiceInter.execute(model);
		
		return "noticeboard";
	}
	
	
	
	
	/*
	 * @RequestMapping("/apart_write") public String apart_write(Model model) {
	 * 
	 * apartServiceInter=new ApartWriteService(apartIDao);
	 * apartServiceInter.execute(model);
	 * 
	 * return "redirect:/home"; }
	 */
	
	@RequestMapping("/apart_write_excel")
	public String apart_write_excel(Model model) {
		
		apartServiceInter=new ApartWriteExcelService(apartIDao);
		apartServiceInter.execute(model);
		
		
		return "redirect:/home";
	}
	
	@RequestMapping("/upload_excel")
	public String upload_excel(Model model) {
		
		//apartServiceInter=new ApartUploadExcelService(apartIDao);
		//apartServiceInter.execute(model);
		
		return "upload_excel";
	}
	
	@RequestMapping("/uploadExcel")
	public String uploadExcel(@RequestParam("file") MultipartFile file) {
		
		System.out.println("uploadExcel");
		
		try (InputStream is = file.getInputStream();
			     Workbook workbook = new XSSFWorkbook(is)) { // XLSX 전용

			    Sheet sheet = workbook.getSheetAt(0); // 첫 번째 시트
			    int startRow = 13; // 0-based index, 14행(A14)이므로 13부터 시작
			    
			    //데이터 생성 실패 함수
			    int totalProcessed = 0;
			    int successCount = 0;
			    int failCount = 0;
			    List<String> failedRows = new ArrayList<>();
			    
			    
			    for (int r = startRow; r <= sheet.getLastRowNum(); r++) {
			    	// 서울 시청 좌표를 기본값으로 사용
			    	BigDecimal latitude = new BigDecimal("37.5665");
			    	BigDecimal longitude = new BigDecimal("126.9780");
			    	
			    	
			        Row row = sheet.getRow(r);
			        if (row == null) continue; // 빈 행 스킵
			        
			        totalProcessed++;
			        
			        try {
			            DataFormatter formatter = new DataFormatter();
			            
			            // 셀 가져오기 (null이면 빈 셀로 처리)
			            Cell cell1 = row.getCell(0, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell2 = row.getCell(1, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell3 = row.getCell(2, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell4 = row.getCell(3, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell5 = row.getCell(4, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell6 = row.getCell(5, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell7 = row.getCell(6, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell8 = row.getCell(7, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell9 = row.getCell(8, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell10 = row.getCell(9, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell11 = row.getCell(10, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell12 = row.getCell(11, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell13 = row.getCell(12, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell14 = row.getCell(13, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell15 = row.getCell(14, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell16 = row.getCell(15, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell17 = row.getCell(16, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell18 = row.getCell(17, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell19 = row.getCell(18, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell20 = row.getCell(19, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            Cell cell21 = row.getCell(20, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
			            
			            // 모든 셀 값을 안전하게 문자열로 변환
			            String sgg = formatter.formatCellValue(cell2).trim();
			            String bunji = formatter.formatCellValue(cell3).trim();
			            String bonBun = formatter.formatCellValue(cell4).trim();
			            String buBun = formatter.formatCellValue(cell5).trim();
			            String danJi = formatter.formatCellValue(cell6).trim();
			            
			            // 면적 처리 (소수점 포함)
			            String areaStr = formatter.formatCellValue(cell7).trim();
			            BigDecimal area = BigDecimal.ZERO;
			            if (!areaStr.isEmpty() && !areaStr.equals("-")) {
			                try {
			                    area = new BigDecimal(areaStr.replaceAll("[^0-9.]", ""));
			                } catch (NumberFormatException e) {
			                    System.err.println("면적 변환 오류: " + areaStr + " (행: " + (r+1) + ")");
			                }
			            }
			            
			            String contractYm = formatter.formatCellValue(cell8).trim();
			            
			            // 계약일 처리
			            String contractDayStr = formatter.formatCellValue(cell9).trim();
			            int contractDay = 0;
			            if (!contractDayStr.isEmpty() && !contractDayStr.equals("-")) {
			                try {
			                    contractDay = Integer.parseInt(contractDayStr.replaceAll("[^0-9]", ""));
			                } catch (NumberFormatException e) {
			                    System.err.println("계약일 변환 오류: " + contractDayStr + " (행: " + (r+1) + ")");
			                }
			            }
			            
			            // 가격 처리 (쉼표 제거)
			            String priceStr = formatter.formatCellValue(cell10).replaceAll(",", "").trim();
			            long price = 0L;
			            if (!priceStr.isEmpty() && !priceStr.equals("-")) {
			                try {
			                    price = Long.parseLong(priceStr.replaceAll("[^0-9]", ""));
			                } catch (NumberFormatException e) {
			                    System.err.println("가격 변환 오류: " + priceStr + " (행: " + (r+1) + ")");
			                }
			            }
			            
			            String dong = formatter.formatCellValue(cell11).trim();
			            
			            // 층 처리
			            String floorStr = formatter.formatCellValue(cell12).trim();
			            int floor = 0;
			            if (!floorStr.isEmpty() && !floorStr.equals("-")) {
			                try {
			                    floor = Integer.parseInt(floorStr.replaceAll("[^0-9]", ""));
			                } catch (NumberFormatException e) {
			                    System.err.println("층 변환 오류: " + floorStr + " (행: " + (r+1) + ")");
			                }
			            }
			            
			            String buyer = formatter.formatCellValue(cell13).trim();
			            String seller = formatter.formatCellValue(cell14).trim();
			            
			            // 건축년도 처리
			            String buildYearStr = formatter.formatCellValue(cell15).trim();
			            int buildYear = 0;
			            if (!buildYearStr.isEmpty() && !buildYearStr.equals("-")) {
			                try {
			                    buildYear = Integer.parseInt(buildYearStr.replaceAll("[^0-9]", ""));
			                } catch (NumberFormatException e) {
			                    System.err.println("건축년도 변환 오류: " + buildYearStr + " (행: " + (r+1) + ")");
			                }
			            }
			            
			            String roadName = formatter.formatCellValue(cell16).trim();
			            String cancelReason = formatter.formatCellValue(cell17).trim();
			            String dealType = formatter.formatCellValue(cell18).trim();
			            String realtorLoc = formatter.formatCellValue(cell19).trim();
			            
			            // 등기일자 처리 (다양한 형식 지원)
			            String regDateStr = formatter.formatCellValue(cell20).trim();
			            Date regDate = null;
			            if (!regDateStr.isEmpty() && !regDateStr.equals("-")) {
			                try {
			                    if (regDateStr.matches("\\d{2}\\.\\d{2}\\.\\d{2}")) {
			                        // "25.06.30" 형식
			                        SimpleDateFormat sdf = new SimpleDateFormat("yy.MM.dd");
			                        regDate = sdf.parse(regDateStr);
			                    } else if (regDateStr.matches("\\d{8}")) {
			                        // "20250604" 형식
			                        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMdd");
			                        regDate = sdf.parse(regDateStr);
			                    } else if (regDateStr.matches("\\d{4}-\\d{2}-\\d{2}")) {
			                        // "2025-06-04" 형식
			                        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
			                        regDate = sdf.parse(regDateStr);
			                    }
			                } catch (ParseException e) {
			                    System.err.println("등기일자 변환 오류: " + regDateStr + " (행: " + (r+1) + ")");
			                }
			            }
			            
			            
			            //sgg와 danji로 검색해서 위도경도를 불러오는 구문
			            
			            
			            String apikey="4e7e4d2b1d544d871a720858c31e72b2";
	   	
			            String query=sgg +" "+bonBun+" "+buBun;
			            String apiUrl="https://dapi.kakao.com/v2/local/search/address.json?query="+URLEncoder.encode(query,"UTF-8");
			            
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
			           
			            // JSON 파싱 (Gson 사용 예시)
			            String response = sb.toString(); // 카카오 API 응답 JSON
			            JSONObject json = new JSONObject(response);

			            // documents 배열 추출
			            JSONArray documents = json.getJSONArray("documents");

			            if (documents.length() > 0) {
			            	JSONObject location = documents.getJSONObject(0);
			            	String lat= location.getString("y");
			            	String log= location.getString("x");
			            	
			            	latitude =new BigDecimal(lat); 
			            	longitude=new BigDecimal(log);       	
			            	
			            	System.out.println("위도: " + latitude + ", 경도: " + longitude);
			            } else {
			            	System.out.println("검색 결과 없음");
			            }
			            System.out.println("위도: " + latitude + ", 경도: " + longitude);
			            
			            // DTO 생성
			            ApartDto apartDto = new ApartDto();
			            apartDto.setSgg(sgg);
			            //bunji 누락
			            apartDto.setBunji(bunji);
			            apartDto.setBonbun(bonBun);
			            apartDto.setBubun(buBun);
			            apartDto.setDanji(danJi);
			            apartDto.setBuildYear(buildYear);
			            apartDto.setRoadName(roadName);
			            apartDto.setLatitude(latitude);
			            apartDto.setLongitude(longitude);

			            ApartOrderDto apartOrderDto = new ApartOrderDto();
			            apartOrderDto.setArea(area);
			            apartOrderDto.setContractYm(contractYm);
			            apartOrderDto.setContractDay(contractDay);
			            apartOrderDto.setPrice(price);
			            apartOrderDto.setDong(dong);
			            apartOrderDto.setFloor(floor);
			            apartOrderDto.setBuyer(buyer);
			            apartOrderDto.setSeller(seller);
			            apartOrderDto.setCancelReason(cancelReason);
			            apartOrderDto.setDealType(dealType);
			            apartOrderDto.setRealtorLoc(realtorLoc);
			            apartOrderDto.setRegDate(regDate);

			            // 예시 출력
			            System.out.println("처리 완료 - 행: " + (r+1) + ", 단지: " + danJi + ", 가격: " + price);
			            
			            // DB에 저장
			            // DB에 저장
			            try {
			                Long apartId = null;
			                
			                // 1. 먼저 동일한 아파트가 이미 존재하는지 확인
			                ApartDto existingApart = apartIDao.apart_select(apartDto);
			                
			                if (existingApart != null) {
			                    // 이미 존재하는 아파트 - apart_id 재사용
			                    apartId = existingApart.getApartId();
			                    System.out.println("기존 아파트 재사용 - ID: " + apartId + ", 단지: " + danJi);
			                } else {
			                    // 새로운 아파트 - apart 테이블에 저장
			                    int result = apartIDao.apart_write(apartDto);
			                    System.out.println("처리 완료 - 행: " + (r+1) + ", 단지: " + danJi + ", 가격: " + price);
			                    if (result > 0) {
			                        apartId = apartDto.getApartId();
			                        System.out.println("새 아파트 저장 - ID: " + apartId + ", 단지: " + danJi);
			                    } else {
			                        System.err.println("Apart 저장 실패 - 행: " + (r+1));
			                        continue; // 다음 행으로 넘어감
			                    }
			                }
			                
			                // 2. apart_order 테이블에 거래 정보 저장 (항상 새로 추가)
			                if (apartId != null) {
			                    apartOrderDto.setApartId(apartId);
			                    
			                    int orderResult = apartIDao.apart_order_write(apartOrderDto);
			                    
			                    if (orderResult > 0) {
			                    	successCount++;
			                        System.out.println("✅ 거래정보 저장 완료 - Apart ID: " + apartId + ", 가격: " + price);
			                    } else {
			                    	failCount++;
			                    	String failInfo = String.format("행:%d, 단지:%s, 가격:%d, 동:%s, 층:%d", 
			                                (r+1), danJi, price, dong, floor);
			                            failedRows.add(failInfo);
			                        System.err.println("❌ 거래정보 저장 실패 - 행: " + (r+1));
			                    }
			                }
			                
			            } catch (Exception e) {
			            	failCount++;
			            	 String failInfo = String.format("행:%d, 단지:%s, 예외:%s", 
			            	            (r+1), danJi, e.getMessage());
			            	        failedRows.add(failInfo);
			                System.err.println("DB 저장 오류 - 행: " + (r+1) + ": " + e.getMessage());
			                e.printStackTrace();
			            }
			           
			            
			        } catch (Exception e) {
			            System.err.println("행 " + (r+1) + " 처리 중 오류 발생: " + e.getMessage());
			            e.printStackTrace();
			            // 개별 행 오류는 로그만 남기고 계속 진행
			            continue;
			        }
			    }
			    
			    // 최종 결과 출력
			    System.out.println("=== 최종 처리 결과 ===");
			    System.out.println("전체 처리: " + totalProcessed);
			    System.out.println("성공: " + successCount);
			    System.out.println("실패: " + failCount);
			    System.out.println("실패한 행들:");
			    for (String fail : failedRows) {
			        System.out.println("  - " + fail);
			    }

			} catch (Exception e) {
			    e.printStackTrace();
			}
		
		return "redirect:/home";
	}
	
	
	
	
	
	
/*
 * @RequestMapping("/apart_write") public String apart_write(Model model) {
 * 
 * apartServiceInter=new ApartWrite2Service(apartIDao);
 * apartServiceInter.execute(model);
 * 
 * return "redirect:/home"; }
 */
	 
	
	
    
	
	
	
	
}
