package com.apartinfo.apart.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ApartDto {
	long apart_id;
	String aptNm;   
	String aptSeq;
    int buildYear;
    String bonbun;
    String bubun;
    String jibun;
    String landCd;
    String landLeaseholdGbn;
    String roadNm;
    String roadNmBonbun;
    String roadNmBubun;
    String roadNmCd;
    String roadNmSeq;
    String roadNmSggCd;
    String roadNmbCd;
    String sggCd;
    String umdCd;
    String umdNm;
}
