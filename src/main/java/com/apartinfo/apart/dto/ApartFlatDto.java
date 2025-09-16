package com.apartinfo.apart.dto;

import java.math.BigDecimal;
import java.util.Date;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;


@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ApartFlatDto {
	
	//apart
	Long apartId;
    String sgg;
    String bunji;
    String bonbun;
    String bubun;
    String danji;
    BigDecimal area;
    int buildYear;
    String roadName;
    //
    BigDecimal latitude;
    BigDecimal longitude;
    
    //apart_order
    Long apartOrderId;
    String contractYm;
    int contractDay;
    Long price;
    String dong;
    int floor;
    String buyer;
    String seller;
    String cancelReason;
    String dealType;
    String realtorLoc;
    Date regDate;
    
    
    //
    // count를 통한 검색
    private Long dealCount;   // count(price)
    private int avgPrice;  // avg(price)
    
    
    //위도 경도 검색
    String location;
    String swLat;
    String swLng;
    String neLat;
    String neLng;
    int tradeCount;
    
    //차트 
    String areaRange;
    String priceRange;
    
    //줌레벨
    int level;
    
    //가격대 검색
    Long activeFilterPriceStart;
    Long activeFilterPriceEnd;
    
    //평형별 검색
    int activeFilterAreaStart;
    int activeFilterAreaEnd;

    //
    int pyeongPrice;
    
    //
    int rankNum;
    
    //
    int maxPrice;
    Double dropRate;
}
