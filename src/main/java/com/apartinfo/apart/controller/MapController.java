package com.apartinfo.apart.controller;

import org.springframework.web.bind.annotation.RequestMapping;

@RequestMapping("/zoom")
public class MapController {
	
}
@GetMapping("/map")
@ResponseBody
public List<ApartDto> getApartData(@RequestParam int zoom,
                                   @RequestParam(required = false) Double latitude,
                                   @RequestParam(required = false) Double longitude) {
    List<ApartDto> result;
    
    if(zoom <= 2) {
        // 시 단위 데이터 조회
        result = apartService.getCityLevelData();
    } else if(zoom <= 4) {
        // 구/동 단위 데이터 조회
        result = apartService.getDistrictLevelData();
    } else {
        // 아파트 단위 데이터 조회
        result = apartService.getApartmentLevelData();
    }

    return result;
}