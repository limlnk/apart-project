package com.apartinfo.apart.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ItemDto {
	// 아파트 기본 정보
    private String aptName;          // 아파트명
    private String aptSeq;           // 아파트일련번호
    private String buildYear;        // 건축연도
    private String excluUseAr;       // 전용면적
    private String floor;            // 층수
    private String aptDong;          // 동
    
    // 위치 정보
    private String sggCd;            // 시군구코드
    private String umdCd;            // 읍면동코드
    private String umdNm;            // 읍면동명
    private String jibun;            // 지번
    private String bonbun;           // 본번
    private String bubun;            // 부번
    private String roadNm;           // 도로명
    private String roadNmBonbun;     // 도로명본번
    private String roadNmBubun;      // 도로명부번
    private String roadNmSggCd;      // 도로명시군구코드
    
    // 거래 정보
    private String dealAmount;       // 거래금액
    private String dealYear;         // 거래년도
    private String dealMonth;        // 거래월
    private String dealDay;          // 거래일
    private String dealingGbn;       // 거래구분
    private String estateAgentSggNm; // 중개업소시군구명
    
    // 기타 정보
    private String landCd;           // 토지코드
    private String landLeaseholdGbn; // 토지임대차구분
    private String buyerGbn;         // 구매자구분
    private String slerGbn;          // 판매자구분
    private String cdealDay;         // 해제사유발생일
    private String cdealType;        // 해제여부
    private String rgstDate;         // 등기일자
    private String roadNmCd;         // 도로명코드
    private String roadNmSeq;        // 도로명일련번호
    private String roadNmbCd;        // 도로명지상지하코드
    
    //위도경도
    private String x;
    private String y;
}
