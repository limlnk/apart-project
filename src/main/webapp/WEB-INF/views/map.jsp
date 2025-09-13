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
<style>
.side-panel {
  position: fixed;
  left: 0;
  top: 0;
  width: 300px;
  height: 100%;
  background: #fff;
  box-shadow: 2px 0 5px rgba(0,0,0,0.3);
  transform: translateX(-100%); /* 숨김 상태 */
  transition: transform 0.3s ease;
  padding: 20px;
  z-index: 1000;
}

.side-panel.active {
  transform: translateX(0); /* 보이기 */
}

#close-panel {
  position: absolute;
  top: 10px;
  right: 10px;
}


/* 지도 컨테이너를 relative로 설정 */
#map {
  position: relative;
  width: 100%;
  height: 80vh;
}

/* 카테고리 버튼 컨테이너를 지도 내부 좌측에 배치 */
#button-container {
	
	margin-top: 200px;
  position: absolute;
  left: 10px;
  top: 10px;
  z-index: 999;
  display: flex;
  flex-direction: column;
  gap: 8px;
}

#button-container button {
  background: rgba(255, 255, 255, 0.9);
  border: 1px solid #ddd;
  border-radius: 4px;
  padding: 8px 12px;
  font-size: 14px;
  cursor: pointer;
  box-shadow: 0 2px 4px rgba(0,0,0,0.2);
  transition: all 0.2s ease;
  min-width: 60px;
}

#button-container button:hover {
  background: rgba(255, 255, 255, 1);
  box-shadow: 0 4px 8px rgba(0,0,0,0.3);
  transform: translateY(-1px);
}

#button-container button.active {
  background: #007bff;
  color: white;
  border-color: #0056b3;
}
</style>

<body>
<%@ include file="./header.jsp" %>

<h2>map</h2>

<!--좌측에 카테고리 버튼-->
<div id="button-container">
	<button>인구</button>
	<button>지역</button>
	<button>유동</button>
	<button>상승</button>
	<button>하락</button>
	<button>밀집</button>
	
</div>

<!-- 좌측 패널 -->
<div id="side-panel" class="side-panel">
  <button id="close-panel">X</button>
  <h2 id="panel-title"></h2>
  <p id="panel-price"></p>
  <p id="panel-tradeCount"></p>
</div>

<!-- 지도 영역 -->
<div id="map" style="width: 100%; height: 80vh;"></div>
<div>map</div>
<script type="text/javascript" src="//dapi.kakao.com/v2/maps/sdk.js?appkey=d1b3416f07275e5515d6e5f5f3fdb500"></script>

<!-- heatmap.js 라이브러리 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/heatmap.js/2.0.5/heatmap.min.js"></script>

<button onclick="getUserLocation()">현재 위치로 이동</button>

<script>
var container = document.getElementById('map');

// 기본 옵션 (서울 시청 좌표)
var options = {
    center: new kakao.maps.LatLng(37.5665, 126.9780),
    level: 3
};

var map = new kakao.maps.Map(container, options);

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
        
        // 사용자 위치에 마커 표시
        var marker = new kakao.maps.Marker({
            position: locPosition,
            map: map
        });
        
        // 인포윈도우로 현재 위치 표시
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

//아파트 데이터를 전달하는 함수 ()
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
	
	
    // 최대 줌 13 제한
    if(level > 13){
        map.setLevel(13);
        level = 13;
    }
    console.log("현재 줌 레벨:", level);
    loadApartData(level,swLat,swLng,neLat,neLng);
});

//아파트 데이터를 전달하는 함수 ()
kakao.maps.event.addListener(map, 'dragend', function() {
    var level = map.getLevel();
	var bounds = map.getBounds();
	var sw = bounds.getSouthWest();
	var ne = bounds.getNorthEast();
	var swLat= sw.getLat();
	var swLng= sw.getLng();
	var neLat =ne.getLat();
	var neLng =ne.getLng();
	bounds.toString();
	
	
    // 최대 줌 13 제한
    if(level > 13){
        map.setLevel(13);
        level = 13;
    }
    console.log("현재 줌 레벨:", level);
    loadApartData(level,swLat,swLng,neLat,neLng);
});

//
var markers = [];
var markerPosition= null;
let infoWindows = [];

//아파트 데이터를 로드하는 함수
function loadApartData(level, swLat, swLng, neLat, neLng) {
    fetch('/zoom?level=' + level + "&swLat=" + swLat + "&swLng=" + swLng + "&neLat=" + neLat + "&neLng=" + neLng)
        .then(res => res.json())
        .then(data => {
            console.log('서버에서 받아온 데이터:', data);
            
            
            
            // 기존 마커 제거
            markers.forEach(m => m.setMap(null));
            markers = [];
            
            //기존 인포윈도우 제거
       		infoWindows.forEach(iw => iw.close());
   			infoWindows = [];
         	
   			
            data.forEach(item => {
                    var latitude = item.latitude;
                    var longitude = item.longitude;
                    var location = item.location;
                    var avgPrice = item.avgPrice;
                    var tradeCount = item.tradeCount;
                    
                    //기본 마커
                    if(item.danji!=null){
						var danji = item.danji;
						
                    }
                    
                    data.forEach(item => console.log(item));
                    
                    console.log('위도:', latitude);
                    console.log('경도:', longitude);
                    console.log('평균 가격:', avgPrice);
                    console.log('지역:', location);
                    console.log('거래횟수:', tradeCount);

                 	// 마커 위치
                    var markerPosition  = new kakao.maps.LatLng(latitude, longitude); 

                    // 마커 생성
                    var marker = new kakao.maps.Marker({
                        position: markerPosition
                    });

                    // 지도에 마커 표시
                    marker.setMap(map);
                 	// 지도에 마커 표시
                    marker.setMap(map);
                    markers.push(marker);
                    
                	//인포윈도우 설정
                 	// 인포윈도우 내용
                    var iwContent = `
                        <div style="padding:10px; font-size:13px;">
                            <b>${location}</b><br>
                            평균가격: ${avgPrice}; <br />
                            거래횟수: ${tradeCount}; <br />
                        </div>`;
                        
                    var infowindow = new kakao.maps.InfoWindow({
                        content : iwContent
                    });
                    
                    infoWindows.push(infowindow);
                 	// 마커 클릭 이벤트
                    kakao.maps.event.addListener(marker, 'click', function() {
                        infowindow.open(map, marker);        // 기존 인포윈도우
                        openSidePanel(item);                  // 좌측 패널 열기
                    });
            });
          
        })
        .catch(error => {
            console.error('데이터 로딩 중 오류 발생:', error);
        });
}

//side-panel
function openSidePanel(item) {

	if(item.danji!=null){
    document.getElementById('panel-title').innerText = item.danji;
    document.getElementById('panel-price').innerText = '평균가격: ' + item.avgPrice;
    document.getElementById('panel-tradeCount').innerText = '거래횟수: ' + item.tradeCount;
	}
	
	if(item.danji==null){
		document.getElementById('panel-title').innerText = item.location;
	    document.getElementById('panel-price').innerText = '평균가격: ' + item.avgPrice;
	    document.getElementById('panel-tradeCount').innerText = '거래횟수: ' + item.tradeCount;
	}
    const panel = document.getElementById('side-panel');
    panel.classList.add('active');

    // 지도 중심 이동 (옵션)
    map.setCenter(new kakao.maps.LatLng(item.latitude, item.longitude));
}

// 닫기 버튼
document.getElementById('close-panel').addEventListener('click', function() {
    document.getElementById('side-panel').classList.remove('active');
});

kakao.maps.event.addListener(marker, 'click', function() {
    infowindow.open(map, marker); // 기존 인포윈도우
    openSidePanel(item); // 좌측 패널 열기
});

</script>

</body>
</html>