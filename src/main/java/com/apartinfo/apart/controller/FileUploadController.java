/*
 * package com.apartinfo.apart.controller;
 * 
 * import org.springframework.stereotype.Controller; import
 * org.springframework.stereotype.Repository;
 * 
 * import lombok.RequiredArgsConstructor; import lombok.extern.slf4j.Slf4j;
 * 
 * //1. 컨트롤러 (JSP 뷰 반환)
 * 
 * @Controller
 * 
 * @RequiredArgsConstructor
 * 
 * @Slf4j public class FileUploadController {
 * 
 * private final CsvDataProcessorService csvDataProcessorService; private final
 * LocationRepository locationRepository; private final ApartRepository
 * apartRepository; private final ApartTradeRepository apartTradeRepository;
 * 
 *//**
	 * 파일 업로드 메인 페이지
	 */
/*
 * @GetMapping("/") public String home(Model model) { addStatsToModel(model);
 * return "index"; }
 * 
 *//**
	 * CSV 파일 업로드 처리
	 */
/*
 * @PostMapping("/upload") public String uploadCsvFile(@RequestParam("csvFile")
 * MultipartFile file, RedirectAttributes redirectAttributes, HttpServletRequest
 * request) {
 * 
 * if (file.isEmpty()) { redirectAttributes.addFlashAttribute("error",
 * "파일을 선택해주세요."); return "redirect:/"; }
 * 
 * if (!file.getOriginalFilename().toLowerCase().endsWith(".csv")) {
 * redirectAttributes.addFlashAttribute("error", "CSV 파일만 업로드 가능합니다."); return
 * "redirect:/"; }
 * 
 * try { // 임시 파일로 저장 String uploadDir = System.getProperty("java.io.tmpdir");
 * String fileName = System.currentTimeMillis() + "_" +
 * file.getOriginalFilename(); Path filePath = Paths.get(uploadDir, fileName);
 * 
 * Files.copy(file.getInputStream(), filePath,
 * StandardCopyOption.REPLACE_EXISTING);
 * 
 * log.info("파일 업로드 완료: {}", filePath);
 * 
 * // 세션에 처리 상태 저장 HttpSession session = request.getSession();
 * session.setAttribute("processing", true); session.setAttribute("fileName",
 * file.getOriginalFilename()); session.setAttribute("fileSize",
 * file.getSize());
 * 
 * // 비동기로 CSV 처리 CompletableFuture.runAsync(() -> { try {
 * csvDataProcessorService.processCsvFile(filePath.toString());
 * session.setAttribute("processing", false); session.setAttribute("success",
 * true); log.info("CSV 파일 처리 완료: {}", fileName); } catch (Exception e) {
 * session.setAttribute("processing", false); session.setAttribute("error",
 * "파일 처리 중 오류 발생: " + e.getMessage()); log.error("CSV 파일 처리 실패", e); } finally
 * { try { Files.deleteIfExists(filePath); } catch (IOException e) {
 * log.warn("임시 파일 삭제 실패: {}", filePath, e); } } });
 * 
 * redirectAttributes.addFlashAttribute("info",
 * "파일 업로드가 완료되었습니다. 데이터 처리가 진행 중입니다.");
 * 
 * } catch (Exception e) { log.error("파일 업로드 실패", e);
 * redirectAttributes.addFlashAttribute("error", "파일 업로드 실패: " +
 * e.getMessage()); }
 * 
 * return "redirect:/"; }
 * 
 *//**
	 * 처리 상태 확인 (AJAX용)
	 */
/*
 * @ResponseBody
 * 
 * @GetMapping("/status") public Map<String, Object>
 * getProcessingStatus(HttpServletRequest request) { HttpSession session =
 * request.getSession(); Map<String, Object> status = new HashMap<>();
 * 
 * status.put("processing", session.getAttribute("processing"));
 * status.put("fileName", session.getAttribute("fileName"));
 * status.put("fileSize", session.getAttribute("fileSize"));
 * status.put("success", session.getAttribute("success")); status.put("error",
 * session.getAttribute("error"));
 * 
 * // 통계 정보 추가 status.put("totalLocations", locationRepository.count());
 * status.put("totalApartments", apartRepository.count());
 * status.put("totalTrades", apartTradeRepository.count());
 * 
 * return status; }
 * 
 *//**
	 * 데이터 초기화
	 */
/*
 * @PostMapping("/reset") public String resetData(RedirectAttributes
 * redirectAttributes) { try { apartTradeRepository.deleteAllInBatch();
 * apartRepository.deleteAllInBatch(); locationRepository.deleteAllInBatch();
 * 
 * redirectAttributes.addFlashAttribute("success", "모든 데이터가 초기화되었습니다."); } catch
 * (Exception e) { redirectAttributes.addFlashAttribute("error", "데이터 초기화 실패: "
 * + e.getMessage()); }
 * 
 * return "redirect:/"; }
 * 
 *//**
	 * 통계 정보 조회 페이지
	 *//*
		 * @GetMapping("/stats") public String showStats(Model model) {
		 * addStatsToModel(model);
		 * 
		 * // 최근 거래 내역 5건 List<ApartTrade> recentTrades = apartTradeRepository
		 * .findTop5ByOrderByCreatedAtDesc(); model.addAttribute("recentTrades",
		 * recentTrades);
		 * 
		 * // 지역별 통계 List<Object[]> locationStats =
		 * apartTradeRepository.getLocationStats(); model.addAttribute("locationStats",
		 * locationStats);
		 * 
		 * return "stats"; }
		 * 
		 * private void addStatsToModel(Model model) {
		 * model.addAttribute("totalLocations", locationRepository.count());
		 * model.addAttribute("totalApartments", apartRepository.count());
		 * model.addAttribute("totalTrades", apartTradeRepository.count()); } }
		 * 
		 * //2. Repository 메소드 추가
		 * 
		 * @Repository public interface ApartTradeRepository extends
		 * JpaRepository<ApartTrade, Long> { // 기존 메소드들...
		 * 
		 * List<ApartTrade> findTop5ByOrderByCreatedAtDesc();
		 * 
		 * @Query("SELECT l.name, l.city, COUNT(t), AVG(t.price) " +
		 * "FROM ApartTrade t JOIN t.apart a JOIN a.location l " +
		 * "GROUP BY l.locationId, l.name, l.city " + "ORDER BY COUNT(t) DESC")
		 * List<Object[]> getLocationStats(); }
		 */
