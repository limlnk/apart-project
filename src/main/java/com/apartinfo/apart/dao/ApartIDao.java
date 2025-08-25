package com.apartinfo.apart.dao;

import org.apache.ibatis.annotations.Mapper;

import com.apartinfo.apart.dto.ApartDto;
import com.apartinfo.apart.dto.ApartOrderDto;

@Mapper
public interface ApartIDao {
	
	
	public void list();

	
	//아파트를 seq로 조회
	public Long apart_select_by_apart_seq(String aptSeq);
		
	//아파트 정보를 생성
	public void apart_write(ApartDto apartDto);
	
	//아파트 거래내역을 생성
	public void apart_order_write(ApartOrderDto apartOrderDto);

}
