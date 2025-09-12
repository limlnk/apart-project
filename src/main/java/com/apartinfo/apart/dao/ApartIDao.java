package com.apartinfo.apart.dao;

import java.util.ArrayList;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import com.apartinfo.apart.dto.ApartDto;
import com.apartinfo.apart.dto.ApartDto;
import com.apartinfo.apart.dto.ApartFlatDto;
import com.apartinfo.apart.dto.ApartOrderDto;
import com.apartinfo.apart.dto.ApartOrderDto;

@Mapper
public interface ApartIDao {
	
	
	public void list();

	
	//아파트 정보 생성
	public int apart_write(ApartDto apartDto);


	//아파트 거래내역 정보 생성
	public int apart_order_write(ApartOrderDto apartOrderDto);


	//단일 아파트 데이터로 아파트 검색
	public ApartDto apart_select(ApartDto apartDto);
	
	//아파트 검색어로 아파트 조회 리스트
	public ArrayList<ApartDto> searchApart(String keyword);
	
	//아파트 키로 아파트 조회 및 거래내역 조회 리스트
	public ArrayList<ApartFlatDto> apart_select_by_id(Long apart_id);
	
	//아파트 아이디로 평형별 아파트 단가 검색 리스트
	public ArrayList<ApartFlatDto> apart_area_price_list(Long apart_id);
	
	//아파트 데이터베이스에서 전부 검색하고 평균단가를 가지고 가져오는 리스트
	public ArrayList<ApartFlatDto> apart_list_with_avg_price();

	// 시,도단위의 검색
	public ArrayList<ApartFlatDto> apart_list_with_sido(@Param("swLat") String swLat,@Param("swLng") String swLng,@Param("neLat") String neLat,@Param("neLng") String neLng);

	//도,구 단위의 검색
	public ArrayList<ApartFlatDto> apart_list_with_gusi(@Param("swLat") String swLat,@Param("swLng") String swLng,@Param("neLat") String neLat,@Param("neLng") String neLng);

	//구,동 단위의 검색
	public ArrayList<ApartFlatDto> apart_list_with_donggu(@Param("swLat") String swLat,@Param("swLng") String swLng,@Param("neLat") String neLat,@Param("neLng") String neLng);

	//일반 아파트 검색
	public ArrayList<ApartFlatDto> apart_list_with_location(@Param("swLat") String swLat,@Param("swLng") String swLng,@Param("neLat") String neLat,@Param("neLng") String neLng);

	//아파트 중 신고가를 갱신한 아파트를 검색
	public ArrayList<ApartFlatDto> apart_filter_highest(@Param("swLat") String swLat,@Param("swLng") String swLng,@Param("neLat") String neLat,
			@Param("neLng") String neLng);

	//지역별 아파트를 검색 리스트
	public ArrayList<ApartFlatDto> apart_region_list();

	//평형별 아파트 가격 검색 리스트
	public ArrayList<ApartFlatDto> apart_area_list();

	//건축년도별 아파트 검색 리스트
	public ArrayList<ApartFlatDto> apart_build_year_list();

	//가격대별 거래량 검색 리스트
	public ArrayList<ApartFlatDto> apart_trade_list();
	
	//평형별 아파트 거래량 검색 리스트
	public ArrayList<ApartFlatDto> apart_area_Trade_list();
	
	//월별 아파트 거래내역 검색 리스트 
	public ArrayList<ApartFlatDto> apart_months_list();
	
	//아파트 가격 리스트
	public ArrayList<ApartFlatDto> apart_rank_list();
	
	//
	public ArrayList<ApartFlatDto> apart_trade_rank_list();
	
	//
	public ArrayList<ApartFlatDto> apart_filter_price(int level, Long activeFilterPriceStart, Long activeFilterPriceEnd,
			String swLat, String swLng, String neLat, String neLng);

	//
	public ArrayList<ApartFlatDto> apart_filter_Area(int level, int activeFilterAreaStart, int activeFilterAreaEnd,
			String swLat, String swLng, String neLat, String neLng);

	//
	public ArrayList<ApartFlatDto> apart_filter_price_highest(int level, String swLat, String swLng, String neLat,
			String neLng);

	//
	public ArrayList<ApartFlatDto> apart_filter_price_down(int level, String swLat, String swLng, String neLat,
			String neLng);

	
	
	
	
}
