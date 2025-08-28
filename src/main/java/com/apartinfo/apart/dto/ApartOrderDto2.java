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
public class ApartOrderDto2 {
	long apartOrderId;
    long apartId;
    BigDecimal area;
    String contractYm;
    int contractDay;
    long price;
    String dong;
    int floor;
    String buyer;
    String seller;
    String cancelReason;
    String dealType;
    String realtorLoc;
    Date regDate;
}
