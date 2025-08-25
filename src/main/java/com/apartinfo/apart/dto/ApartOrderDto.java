package com.apartinfo.apart.dto;

import java.math.BigDecimal;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ApartOrderDto {
	 long apart_order_id;
	 long apart_id;
	 String dealAmount;
	 int dealYear;
	 int dealMonth;
	 int dealDay;
	 String floor;
	 BigDecimal excluUseAr;
	 String buyerGbn;
	 String slerGbn;
	 String estateAgentSggNm;
}
