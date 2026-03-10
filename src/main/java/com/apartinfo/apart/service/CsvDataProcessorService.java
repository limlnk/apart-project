/*
 * package com.apartinfo.apart.service;
 * 
 * import java.io.BufferedReader; import java.io.InputStreamReader; import
 * java.io.StringReader; import java.math.BigDecimal; import
 * java.net.HttpURLConnection; import java.net.URL; import
 * java.nio.charset.Charset; import java.nio.file.Files; import
 * java.nio.file.Paths; import java.time.LocalDate; import
 * java.time.format.DateTimeFormatter; import java.util.ArrayList; import
 * java.util.List; import java.util.concurrent.TimeUnit;
 * 
 * import javax.tools.DocumentationTool.Location; import
 * javax.xml.parsers.DocumentBuilder; import
 * javax.xml.parsers.DocumentBuilderFactory;
 * 
 * import org.springframework.dao.DuplicateKeyException; import
 * org.springframework.stereotype.Service; import
 * org.springframework.transaction.annotation.Transactional; import
 * org.springframework.ui.Model; import org.w3c.dom.Document; import
 * org.w3c.dom.NodeList; import org.w3c.dom.Element; import
 * org.xml.sax.InputSource;
 * 
 * import com.apartinfo.apart.controller.ApartTradeRepository; import
 * com.apartinfo.apart.dao.ApartIDao; import com.apartinfo.apart.dto.ApartDto;
 * import com.apartinfo.apart.dto.ApartOrderDto;
 * 
 * import lombok.RequiredArgsConstructor;
 * 
 * //2. CSV 처리 서비스 (간단 버전)
 * 
 * @Service
 * 
 * @Transactional
 * 
 * @RequiredArgsConstructor public class CsvDataProcessorService {
 * 
 * private final LocationRepository locationRepository; private final
 * ApartRepository apartRepository; private final ApartTradeRepository
 * apartTradeRepository;
 * 
 * public void processCsvFile(String filePath) throws Exception { List<String>
 * lines = Files.readAllLines(Paths.get(filePath), Charset.forName("EUC-KR"));
 * 
 * // 첫 번째 줄은 헤더이므로 제외 for (int i = 1; i < lines.size(); i++) { String line =
 * lines.get(i); String[] columns = parseCSVLine(line);
 * 
 * if (columns.length >= 15) { processRecord(columns); } } }
 * 
 * private void processRecord(String[] columns) { try { // 1. 지역 처리 String
 * sigungu = columns[1]; // 시군구 Location location =
 * findOrCreateLocation(sigungu);
 * 
 * // 2. 아파트 처리 String apartmentName = columns[5]; // 단지명 String address =
 * columns[2]; // 번지 Apart apart = findOrCreateApart(apartmentName, address,
 * location);
 * 
 * // 3. 거래내역 저장 ApartTrade trade = new ApartTrade(); trade.setApart(apart);
 * trade.setArea(new BigDecimal(columns[6])); // 전용면적
 * trade.setPrice(Long.parseLong(columns[9].replace(",", "").replace("\"",
 * ""))); // 거래금액 trade.setTransactionDate(parseDate(columns[7], columns[8]));
 * // 계약년월 + 계약일 trade.setDong(columns[10]); // 동 trade.setFloor(columns[11]);
 * // 층 trade.setBuyer(columns[12]); // 매수자 trade.setSeller(columns[13]); // 매도자
 * trade.setBuildYear(Integer.parseInt(columns[14])); // 건축년도
 * 
 * apartTradeRepository.save(trade);
 * 
 * } catch (Exception e) { System.out.println("레코드 처리 실패: " + String.join(",",
 * columns)); } }
 * 
 * private Location findOrCreateLocation(String sigungu) { String[] parts =
 * sigungu.split(" "); String city = parts[0].replace("특별시", "").replace("광역시",
 * ""); String district = parts.length > 1 ? parts[1] : ""; String name = city +
 * " " + district;
 * 
 * return locationRepository.findByName(name.trim()) .orElseGet(() -> { Location
 * location = new Location(); location.setName(name.trim());
 * location.setFullName(sigungu); location.setCity(city);
 * location.setDistrict(district); return locationRepository.save(location); });
 * }
 * 
 * private Apart findOrCreateApart(String apartmentName, String address,
 * Location location) { return
 * apartRepository.findByNameAndAddressAndLocationLocationId( apartmentName,
 * address, location.getLocationId()) .orElseGet(() -> { Apart apart = new
 * Apart(); apart.setName(apartmentName); apart.setAddress(address);
 * apart.setLocation(location); return apartRepository.save(apart); }); }
 * 
 * private LocalDate parseDate(String yearMonth, String day) { try { int year =
 * Integer.parseInt(yearMonth.substring(0, 4)); int month =
 * Integer.parseInt(yearMonth.substring(4, 6)); int dayInt =
 * Integer.parseInt(day); return LocalDate.of(year, month, dayInt); } catch
 * (Exception e) { return LocalDate.now(); } }
 * 
 * private String[] parseCSVLine(String line) { // 간단한 CSV 파싱 (큰따옴표 안의 쉼표 고려)
 * List<String> result = new ArrayList<>(); StringBuilder current = new
 * StringBuilder(); boolean inQuotes = false;
 * 
 * for (char c : line.toCharArray()) { if (c == '"') { inQuotes = !inQuotes; }
 * else if (c == ',' && !inQuotes) { result.add(current.toString()); current =
 * new StringBuilder(); } else { current.append(c); } }
 * result.add(current.toString());
 * 
 * return result.toArray(new String[0]); } }
 */