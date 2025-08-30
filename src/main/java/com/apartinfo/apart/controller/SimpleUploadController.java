/*
 * package com.apartinfo.apart.controller;
 * 
 * import java.nio.file.Files; import java.nio.file.Path; import
 * java.nio.file.Paths;
 * 
 * import org.springframework.stereotype.Controller; import
 * org.springframework.web.bind.annotation.GetMapping; import
 * org.springframework.web.bind.annotation.PostMapping; import
 * org.springframework.web.bind.annotation.RequestParam; import
 * org.springframework.web.multipart.MultipartFile;
 * 
 * import ch.qos.logback.core.model.Model; import
 * lombok.RequiredArgsConstructor;
 * 
 * //1. 컨트롤러 (간단 버전)
 * 
 * @Controller
 * 
 * @RequiredArgsConstructor public class SimpleUploadController {
 * 
 * private final CsvDataProcessorService csvDataProcessorService;
 * 
 * @GetMapping("/") public String home() { return "upload"; }
 * 
 * @PostMapping("/upload") public String uploadCsv(@RequestParam("file")
 * MultipartFile file, Model model) { if (file.isEmpty()) {
 * model.addAttribute("message", "파일을 선택해주세요."); return "upload"; }
 * 
 * try { // 임시 파일로 저장 String fileName = System.currentTimeMillis() + "_" +
 * file.getOriginalFilename(); Path tempFile =
 * Paths.get(System.getProperty("java.io.tmpdir"), fileName);
 * file.transferTo(tempFile.toFile());
 * 
 * // CSV 처리 csvDataProcessorService.processCsvFile(tempFile.toString());
 * 
 * // 임시 파일 삭제 Files.delete(tempFile);
 * 
 * model.addAttribute("message", "파일 업로드 완료!");
 * 
 * } catch (Exception e) { model.addAttribute("message", "업로드 실패: " +
 * e.getMessage()); }
 * 
 * return "upload"; } }
 */