<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ include file="./header.jsp" %>

<h2>map</h2>
<div id="map" style="width:100%;height:500px;"></div>
<div>map</div>
<script type="text/javascript" src="//dapi.kakao.com/v2/maps/sdk.js?appkey=d1b3416f07275e5515d6e5f5f3fdb500"></script>


<c:if test="${apartFlatDtos!=null}">
	<c:forEach var="apartFlatDto" items="${apartFlatDtos }">
		<p>${apartFlatDto.apartId }</p>
		<p>${apartFlatDto.sgg }</p>
		<p>${apartFlatDto.bunji }</p>
		<p>${apartFlatDto.bonbun }</p>
		<p>${apartFlatDto.bubun }</p>
		<p>${apartFlatDto.buildYear }</p>
		<p>${apartFlatDto.roadName }</p>
		<p>${apartFlatDto.latitude }</p>
		<p>${apartFlatDto.longitude }</p>
		<p>${apartFlatDto.danji }</p>
		<p>${apartFlatDto.avgPrice }</p>
		<p></p>
	</c:forEach>
</c:if>
<button onclick="getUserLocation()">버튼입니다.</button>
<%-- 
<!-- 기본 데이터 표시 -->
 <c:if test="${success}">
        <p>응답 코드: ${responseCode}</p>
        <h3>API 응답 데이터:</h3>
        <pre>${apartData}</pre>
       	<p>${apartData.get }</p>
    </c:if>
    
    <c:if test="${not success}">
        <p style="color: red;">오류 발생: ${error}</p>
        <p>응답 코드: ${responseCode}</p>
    </c:if>

<!-- 해당 위치에 마커 표시 -->
<!-- 해당 위치에 마커 표시 -->
<c:forEach var="item" items="${itemlist}" varStatus="status">
	     <!--   model.addAttribute("itemlist", allItemList); // 모든 거래 데이터
	    model.addAttribute("apartmentGroups", apartmentGroups); // 아파트별 그룹
 -->		
	

	<p>${item.x }</p>
	<p>${item.y }</p>
	<p>=============</p>
    <div style="border: 2px solid #ddd; margin: 15px 0; padding: 20px; border-radius: 10px; background-color: #f9f9f9;">
        <h3 style="color: #2c5aa0; margin-top: 0;">🏢 아이템 ${status.index + 1}</h3>
        
        <!-- 아파트 기본 정보 -->
        <div style="background-color: #e8f4fd; padding: 10px; margin: 10px 0; border-radius: 5px;">
            <h4 style="color: #1976d2; margin: 0 0 10px 0;">🏠 아파트 기본 정보</h4>
            <strong>아파트명:</strong> ${item.aptName}<br/>
            <strong>아파트 일련번호:</strong> ${item.aptSeq}<br/>
            <strong>건축연도:</strong> ${item.buildYear}년<br/>
            <strong>전용면적:</strong> ${item.excluUseAr}㎡<br/>
            <strong>층수:</strong> ${item.floor}층<br/>
            <strong>동:</strong> ${empty item.aptDong ? '정보없음' : item.aptDong}<br/>
        </div>

        <!-- 위치 정보 -->
        <div style="background-color: #fff3e0; padding: 10px; margin: 10px 0; border-radius: 5px;">
            <h4 style="color: #f57c00; margin: 0 0 10px 0;">📍 위치 정보</h4>
            <strong>지역:</strong> ${item.estateAgentSggNm}<br/>
            <strong>읍면동:</strong> ${item.umdNm}<br/>
            <strong>지번:</strong> ${item.jibun}
            <c:if test="${not empty item.bonbun and item.bonbun != '0000'}">-${item.bonbun}</c:if>
            <c:if test="${not empty item.bubun and item.bubun != '0000'}">-${item.bubun}</c:if><br/>
            <strong>도로명 주소:</strong> ${item.roadNm} ${item.roadNmBonbun}
            <c:if test="${not empty item.roadNmBubun and item.roadNmBubun != '00000'}">-${item.roadNmBubun}</c:if><br/>
            <strong>시군구코드:</strong> ${item.sggCd}<br/>
            <strong>읍면동코드:</strong> ${item.umdCd}<br/>
            <strong>도로명시군구코드:</strong> ${item.roadNmSggCd}<br/>
        </div>

        <!-- 거래 정보 -->
        <div style="background-color: #f3e5f5; padding: 10px; margin: 10px 0; border-radius: 5px;">
            <h4 style="color: #7b1fa2; margin: 0 0 10px 0;">💰 거래 정보</h4>
            <strong>거래금액:</strong> <span style="color: #e74c3c; font-size: 18px; font-weight: bold;">${item.dealAmount}만원</span><br/>
            <strong>거래일:</strong> ${item.dealYear}년 ${item.dealMonth}월 ${item.dealDay}일<br/>
            <strong>거래구분:</strong> ${item.dealingGbn}<br/>
            <strong>중개업소 지역:</strong> ${item.estateAgentSggNm}<br/>
        </div>

        <!-- 토지 및 기타 정보 -->
        <div style="background-color: #e8f5e8; padding: 10px; margin: 10px 0; border-radius: 5px;">
            <h4 style="color: #388e3c; margin: 0 0 10px 0;">📋 토지 및 기타 정보</h4>
            <strong>토지코드:</strong> ${item.landCd}<br/>
            <strong>토지임대차구분:</strong> 
            <c:choose>
                <c:when test="${item.landLeaseholdGbn eq 'N'}">일반소유</c:when>
                <c:when test="${item.landLeaseholdGbn eq 'Y'}">임대차</c:when>
                <c:otherwise>${empty item.landLeaseholdGbn ? '정보없음' : item.landLeaseholdGbn}</c:otherwise>
            </c:choose><br/>
            <strong>구매자구분:</strong> ${empty item.buyerGbn ? '정보없음' : item.buyerGbn}<br/>
            <strong>판매자구분:</strong> ${empty item.slerGbn ? '정보없음' : item.slerGbn}<br/>
        </div>

        <!-- 상세 부가 정보 -->
        <div style="background-color: #fafafa; padding: 10px; margin: 10px 0; border-radius: 5px;">
            <h4 style="color: #616161; margin: 0 0 10px 0;">📄 상세 부가 정보</h4>
            <strong>해제사유발생일:</strong> ${empty item.cdealDay ? '정보없음' : item.cdealDay}<br/>
            <strong>해제여부:</strong> ${empty item.cdealType ? '정보없음' : item.cdealType}<br/>
            <strong>등기일자:</strong> ${empty item.rgstDate ? '정보없음' : item.rgstDate}<br/>
            <strong>도로명코드:</strong> ${item.roadNmCd}<br/>
            <strong>도로명일련번호:</strong> ${item.roadNmSeq}<br/>
            <strong>도로명지상지하코드:</strong> ${item.roadNmbCd}<br/>
        </div>

        <!-- 요약 정보 -->
        <div style="background-color: #fff8e1; padding: 15px; margin: 10px 0; border-radius: 5px; border-left: 5px solid #ffc107;">
            <h4 style="color: #f57c00; margin: 0 0 10px 0;">📊 요약</h4>
            <p style="margin: 5px 0; font-size: 16px;">
                <strong>${item.aptName}</strong> (${item.buildYear}년 건축, ${item.excluUseAr}㎡, ${item.floor}층)이 
                <strong>${item.dealYear}년 ${item.dealMonth}월 ${item.dealDay}일</strong>에 
                <strong style="color: #e74c3c;">${item.dealAmount}만원</strong>에 거래되었습니다.
            </p>
            <p style="margin: 5px 0; color: #666;">
                📍 위치: ${item.estateAgentSggNm} ${item.umdNm} ${item.jibun}
                <c:if test="${not empty item.roadNm}">
                    <br/>🛣️ 도로명: ${item.roadNm} ${item.roadNmBonbun}
                </c:if>
            </p>
        </div>
    </div>
    
    <hr style="border: 1px solid #ddd; margin: 20px 0;"/>
</c:forEach>

<!-- 총 개수 표시 -->
<div style="text-align: center; margin: 20px 0; padding: 15px; background-color: #e3f2fd; border-radius: 10px;">
    <h3 style="color: #1976d2; margin: 0;">📈 총 거래 건수: ${fn:length(itemlist)}건</h3>
</div> --%>




<script>
var container = document.getElementById('map');

// 기본 옵션 (서울 시청 좌표)
var options = {
    center: new kakao.maps.LatLng(37.5665, 126.9780),
    level: 3
};

var map = new kakao.maps.Map(container, options);


kakao.maps.event.addListener(map, 'zoom_changed', function() {
    var level = map.getLevel();
	var bounds = map.getBounds();
	var sw = bounds.getSouthWest();
	var ne = bounds.getNorthEast();
	var swLat= sw.getLat();
	var swLng= sw.getLng();
	var neLat =ne.getLat();
	var neLng =ne.getLng();
	bounds.toString();
	
	
    // 최대 줌 14 제한
    if(level > 14){
        map.setLevel(14);
        level = 14;
    }
    console.log("현재 줌 레벨:", level);
    loadApartData(level,swLat,swLng,neLat,neLng);
});

var markers = [];

function removeAllMarkers() {
    for(var i=0; i<markers.length; i++){
        markers[i].setMap(null);
    }
    markers = [];
}

//지오코드
var geocoder =new kakao.maps.services.Geocoder();

//히트맵 레이어 변수
var heatmap;

// 아파트 데이터를 히트맵으로 로드하는 함수
function loadApartData(level, swLat, swLng, neLat, neLng) {
    fetch('/zoom?level=' + level + "&swLat=" + swLat + "&swLng=" + swLng + "&neLat=" + neLat + "&neLng=" + neLng)
        .then(res => res.json())
        .then(data => {
            console.log('서버에서 받아온 데이터:', data);

            // 기존 마커와 히트맵 제거
            removeAllMarkers();
            removeHeatmap();

            // 히트맵 데이터 준비
            var heatmapData = [];
            var maxPrice = 0;
            var maxCount = 0;
            
            data.forEach(item->{
				var location = item.location;
				var avgPrice= item.avgPrice;
				var tradeCount=item.tradeCount;
				
				
				var geocoder = new kakao.maps.services.Geocoder();
		        
				geocoder.addressSearch(locationName, function(result, status) {
		            if (status === kakao.maps.services.Status.OK) {
		                resolve({
		                    lat: parseFloat(result[0].y),
		                    lng: parseFloat(result[0].x)
		                    console.log('좌표:', lat ,"lng:",lng);
		                });
		            } else {
		                console.warn('좌표를 찾을 수 없습니다:', locationName);
		                resolve(null);
		            }
		        });
				
		        
            });

           
}

//지오코드로 받은 값을 검색
var geocoder =new kakao.maps.services.Geocoder();

function search(){
geocoder.addressSearch(''function(result,status))
}

//히트맵 생성
var points = [
	
	//화성시 데이터를 어떻게 가져오는데
	//화성시는 지오코드로 검색, 
  {lat:37.5665, lng:126.9780, value:10},
  {lat:37.5651, lng:126.9895, value:7},
  {lat:37.5700, lng:126.9768, value:15}
];

points.forEach(function(p){
  var circle = new kakao.maps.Circle({
      center : new kakao.maps.LatLng(p.lat, p.lng),
      radius: 200, // m 단위
      strokeWeight: 0,
      fillColor: 'rgba(255,0,0,0.4)', // 빨강 반투명
      fillOpacity: Math.min(0.1 + p.value/20, 0.8) // 값에 따라 투명도
  });
  circle.setMap(map);
});

// 히트맵 생성 함수
function createHeatmap(heatmapData) {
    heatmap = new kakao.maps.HeatMap({
        positions: heatmapData,
        map: map,
        radius: 50, // 히트맵 포인트 반지름
        opacity: 0.6, // 투명도
        gradient: {
            0.2: 'rgb(0, 255, 255)', // 낮은 값: 청록색
            0.4: 'rgb(0, 255, 0)',   // 중간값: 녹색  
            0.6: 'rgb(255, 255, 0)', // 높은값: 노란색
            0.8: 'rgb(255, 165, 0)', // 더 높은값: 주황색
            1.0: 'rgb(255, 0, 0)'    // 최고값: 빨간색
        }
    });
}

// 지역별 정보 마커 생성 (히트맵과 함께 표시)
function createRegionMarkers(data) {
    data.forEach(item => {
        if (item.location && item.avgPrice && item.dealCount) {
            getLocationCoordinates(item.location)
                .then(coords => {
                    if (coords) {
                        // 커스텀 오버레이로 지역 정보 표시
                        var overlayContent = 
                            '<div class="region-info" style="' +
                            'background: rgba(255,255,255,0.9); ' +
                            'border: 2px solid #333; ' +
                            'border-radius: 8px; ' +
                            'padding: 8px; ' +
                            'font-size: 12px; ' +
                            'text-align: center; ' +
                            'box-shadow: 0 2px 4px rgba(0,0,0,0.3);' +
                            '">' +
                            '<strong>' + item.location + '</strong><br>' +
                            '평균: ' + Math.round(item.avgPrice).toLocaleString() + '만원<br>' +
                            '거래: ' + item.dealCount + '건' +
                            '</div>';

                        var overlay = new kakao.maps.CustomOverlay({
                            content: overlayContent,
                            position: new kakao.maps.LatLng(coords.lat, coords.lng),
                            yAnchor: 1
                        });

                        overlay.setMap(map);
                        markers.push(overlay); // 나중에 제거할 수 있도록 저장
                    }
                });
        }
    });
}

// 지역명으로 좌표를 구하는 함수 (Kakao Geocoding API 사용)
function getLocationCoordinates(locationName) {
    return new Promise((resolve, reject) => {
        var geocoder = new kakao.maps.services.Geocoder();
        
        geocoder.addressSearch(locationName, function(result, status) {
            if (status === kakao.maps.services.Status.OK) {
                resolve({
                    lat: parseFloat(result[0].y),
                    lng: parseFloat(result[0].x)
                });
            } else {
                console.warn('좌표를 찾을 수 없습니다:', locationName);
                resolve(null);
            }
        });
    });
}

// 기존 히트맵 제거 함수
function removeHeatmap() {
    if (heatmap) {
        heatmap.setMap(null);
        heatmap = null;
    }
}

// 기존 마커 제거 함수 (수정)
function removeAllMarkers() {
    if (markers && markers.length > 0) {
        markers.forEach(marker => {
            if (marker.setMap) {
                marker.setMap(null);
            }
        });
        markers = [];
    }
}

// 아파트 데이터로 마커 생성
var apartmentPositions = [];

<c:forEach var="item" items="${itemlist}" varStatus="status">
    <c:if test="${not empty item.x and not empty item.y}">
        apartmentPositions.push({
            title: '${item.aptName}',
            latlng: new kakao.maps.LatLng(${item.y}, ${item.x}), // 위도, 경도 순서
            aptName: '${item.aptName}',
            buildYear: '${item.buildYear}',
            excluUseAr: '${item.excluUseAr}',
            floor: '${item.floor}',
            dealAmount: '${item.dealAmount}',
            dealDate: '${item.dealYear}.${item.dealMonth}.${item.dealDay}',
            address: '${item.estateAgentSggNm} ${item.umdNm} ${item.jibun}'
        });
    </c:if>
</c:forEach>

console.log('아파트 마커 개수:', apartmentPositions.length);


// 아파트 마커 생성 및 표시
for (var i = 0; i < apartmentPositions.length; i++) {
    // 마커 생성
    var marker = new kakao.maps.Marker({
        map: map,
        position: apartmentPositions[i].latlng,
        title: apartmentPositions[i].title
    });
    
    // 인포윈도우 내용 생성
    var infoContent = '<div style="padding:10px; min-width:200px;">' +
                      '<h4 style="margin:0 0 5px 0; color:#333;">' + apartmentPositions[i].aptName + '</h4>' +
                      '<p style="margin:2px 0; font-size:12px;">📅 ' + apartmentPositions[i].buildYear + '년 건축</p>' +
                      '<p style="margin:2px 0; font-size:12px;">📐 ' + apartmentPositions[i].excluUseAr + '㎡, ' + apartmentPositions[i].floor + '층</p>' +
                      '<p style="margin:2px 0; font-size:12px; color:#e74c3c; font-weight:bold;">💰 ' + apartmentPositions[i].dealAmount + '만원</p>' +
                      '<p style="margin:2px 0; font-size:12px;">📅 ' + apartmentPositions[i].dealDate + ' 거래</p>' +
                      '<p style="margin:2px 0; font-size:11px; color:#666;">📍 ' + apartmentPositions[i].address + '</p>' +
                      '</div>';
    
    // 인포윈도우 생성
    var infowindow = new kakao.maps.InfoWindow({
        content: infoContent
    });
    
    // 마커 클릭 이벤트 등록 (클로저 사용)
    (function(marker, infowindow) {
        var isopen=false;
        kakao.maps.event.addListener(marker,'click',function(){
			//
			if(infowindow.getMap()){
				infowindow.close();
			}else{
				infowindow.open(map,marker);
			}
        });
 
    })(marker, infowindow);

}

//✅ 수정된 사용자 위치 함수 (버튼용)
function getUserLocation(){
    if(navigator.geolocation){
        navigator.geolocation.getCurrentPosition(
            function(position){
                var lat = position.coords.latitude;
                var lon = position.coords.longitude;
                
                console.log("사용자 위치 감지: ", lat, lon);
                
                // 현재 페이지에 위치 파라미터를 추가하여 리다이렉트
                location.href = 'map?latitude=' + lat + '&longitude=' + lon;
            },
            function(error) {
                console.error("위치 정보를 가져올 수 없습니다:", error);
                alert("위치 정보를 가져올 수 없습니다.");
            },
            {
                enableHighAccuracy: true,
                timeout: 10000,
                maximumAge: 60000
            }
        );
    } else {
        alert("이 브라우저는 위치 서비스를 지원하지 않습니다.");
    }
}

// 사용자 위치 가져오기
if (navigator.geolocation) {
    navigator.geolocation.getCurrentPosition(function(position) {
        var lat = position.coords.latitude; // 위도
        var lon = position.coords.longitude; // 경도
        
        // 사용자 위치로 지도 중심 이동
        var locPosition = new kakao.maps.LatLng(lat, lon);
        map.setCenter(locPosition);
        
        // 사용자 위치에 마커 표시 (선택사항)
        var marker = new kakao.maps.Marker({
            position: locPosition,
            map: map
        });
        
        // 인포윈도우로 현재 위치 표시 (선택사항)
        var infowindow = new kakao.maps.InfoWindow({
            content: '<div style="padding:5px;">현재 위치</div>',
            removable: true
        });
        infowindow.open(map, marker);
        
        console.log("사용자 위치: " + lat + ", " + lon);
        
    }, function(error) {
        // 위치 가져오기 실패시 처리
        console.error("위치 정보를 가져올 수 없습니다.", error);
        alert("위치 정보를 가져올 수 없습니다. 기본 위치로 설정됩니다.");
    });
} else {
    alert("이 브라우저는 Geolocation을 지원하지 않습니다.");
}
</script>

</body>
</html>