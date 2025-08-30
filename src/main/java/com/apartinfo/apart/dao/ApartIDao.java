package com.apartinfo.apart.dao;

import java.util.ArrayList;

import org.apache.ibatis.annotations.Mapper;

import com.apartinfo.apart.dto.ApartDto;
import com.apartinfo.apart.dto.ApartDto2;
import com.apartinfo.apart.dto.ApartFlatDto;
import com.apartinfo.apart.dto.ApartOrderDto;
import com.apartinfo.apart.dto.ApartOrderDto2;

@Mapper
public interface ApartIDao {
	
	
	public void list();

	
	//아파트 정보 생성
	public int apart_write(ApartDto2 apartDto);


	//아파트 거래내역 정보 생성
	public int apart_order_write(ApartOrderDto2 apartOrderDto);


	//단일 아파트 데이터로 아파트 검색
	public ApartDto2 apart_select(ApartDto2 apartDto);
	
	//아파트 검색어로 아파트 조회 리스트
	public ArrayList<ApartDto2> searchApart(String keyword);
	
	//아파트 키로 아파트 조회 및 거래내역 조회 리스트
	public ArrayList<ApartFlatDto> apart_select_by_id(Long apart_id);

	//아파트 데이터베이스에서 전부 검색하고 평균단가를 가지고 가져오는 리스트
	public ArrayList<ApartFlatDto> apart_list_with_avg_price();
	
}
