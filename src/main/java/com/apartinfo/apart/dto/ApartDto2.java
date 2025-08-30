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
public class ApartDto2 {
    Long apartId;
    String sgg;
    String bunji;
    String bonbun;
    String bubun;
    String danji;
    int buildYear;
    String roadName;
    
    //
    BigDecimal latitude;
    BigDecimal longitude;
}
