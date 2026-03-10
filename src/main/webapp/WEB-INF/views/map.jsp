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
  width: 350px;
  height: 100%;
  background: #fff;
  box-shadow: 2px 0 5px rgba(0,0,0,0.3);
  transform: translateX(-100%); /* 숨김 상태 */
  transition: transform 0.3s ease;
  padding: 20px;
  z-index: 1000;
  overflow-y: auto;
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

/* 거래내역 스타일 */
.trade-item {
  border-bottom: 1px solid #eee;
  padding: 10px 0;
  font-size: 14px;
}

.trade-item:last-child {
  border-bottom: none;
}

.trade-date {
  font-weight: bold;
  color: #333;
}

.trade-price {
  color: #007bff;
  font-weight: bold;
}

.trade-details {
  color: #666;
  font-size: 12px;
  margin-top: 5px;
}

#trade-list {
  max-height: 300px;
  overflow-y: auto;
}

#price-chart-container {
  margin: 20px 0;
}

/*  */
#price-options {
    margin-top: 5px;
    margin-left: 10px;
    display: flex;
    flex-direction: column;
    gap: 5px;
  }
  .hidden {
    display: none;
  }
  #price-options button {
    background: #f0f0f0;
    border: 1px solid #ccc;
    padding: 5px;
    cursor: pointer;
  }
  #price-options button:hover {
    background: #dcdcdc;
  }

/*  */

 #button-container {
    display: flex;
    flex-direction: column;
    gap: 5px;
    width: 100px;
  }

  #button-container > button {
    padding: 8px;
    font-size: 14px;
    cursor: pointer;
  }

  #button-container div {
    margin-left: 15px;
    display: flex;
    flex-direction: column;
    gap: 5px;
  }

  .hidden {
    display: none;
  }

  #button-container div button {
    background: #f0f0f0;
    border: 1px solid #ccc;
    padding: 5px;
    cursor: pointer;
  }

  #button-container div button:hover {
    background: #dcdcdc;
  }

</style>

<body>
<%@ include file="./header.jsp" %>

<br />

<!-- 좌측 패널 -->
<div id="side-panel" class="side-panel">
  <button id="close-panel">X</button>
  <h2 id="panel-title"></h2>
  
  <p id="panel-price"></p>
  <p id="panel-tradeCount"></p>
  <p id="panel-maxprice"></p>
  <p id="panel-dropRate"></p>
  <p id="panel-highestPrice"></p>
  <p id="panel-downTrade"></p>
  
  <button id="panel-button"></button>
  <!-- 시세 그래프 영역 -->
  <div id="price-chart-container" style="display: none;">
    <h3>시세 변동</h3>
    <canvas id="priceChart" width="300" height="150"></canvas>
  </div> 
  
  <!-- 거래내역 영역 -->
  <div id="trade-list-container" style="display: none;">
    <h3>거래내역</h3>
      <div id="div-container">거래내역</div>
    <div id="trade-list" style="max-height: 400px; overflow-y: auto;">
      거래내역 테이블이 여기에 동적으로 추가됩니다
    </div>
  </div> 

</div>

<!-- 좌측 버튼 -->
<div id="button-container">
  <!-- 가격 -->
  <button id="price-btn">가격</button>
  <div id="price-options" class="hidden">
    <button id="pbtn1" data-range="0-10000">1억 미만</button>
    <button id="pbtn2" data-range="10000-50000">1억 ~ 5억</button>
    <button id="pbtn3" data-range="50000-100000">5억 ~ 10억</button>
    <button id="pbtn4" data-range="100000+">10억 이상</button>
  </div>

  <!-- 평형 -->
  <button id="area-btn">평형</button>
  <div id="area-options" class="hidden">
  	<button id="abtn1" data-range="0-10">10평 미만</button>
  	<button id="abtn2" data-range="10-20">10평 ~ 20평</button>
  	<button id="abtn3" data-range="20-30">20평 ~ 30평</button>
  	<button id="abtn4" data-range="30-40">30평 ~ 40평</button>
  	<button id="abtn5" data-range="40-">40평 이상</button>
  </div>
  <button id="high-btn">신고가</button>
  <button id="drop-btn">하락거래</button>
</div>

<!-- 지도 영역 -->
<div id="map" style="width: 100%; height: 80vh;"></div>

<script type="text/javascript" src="//dapi.kakao.com/v2/maps/sdk.js?appkey=d1b3416f07275e5515d6e5f5f3fdb500"></script>

<!-- heatmap.js 라이브러리 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/heatmap.js/2.0.5/heatmap.min.js"></script>

<!-- Chart.js 라이브러리 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.9.1/chart.min.js"></script>

<button onclick="getUserLocation()">현재 위치로 이동</button>

<script>
var container = document.getElementById('map');
var priceChart = null; // 차트 인스턴스 저장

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
	
    // 최대 줌 13 제한
    if(level > 13){
        map.setLevel(13);
        level = 13;
    }
    console.log("현재 줌 레벨:", level);
    
     if(activeFilter){
		loadFilteredData(level, swLat, swLng,neLat,neLng,activeFilter);
    }else{
	    loadApartData(level,swLat,swLng,neLat,neLng);	
    }     
     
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
	
    // 최대 줌 13 제한
    if(level > 13){
        map.setLevel(13);
        level = 13;
    }
    console.log("현재 줌 레벨:", level);
    
    //만약 버튼이 활성화되어 있으면 데이터 검색을 다시
    if(activeFilter){
		loadFilteredData(level, swLat, swLng,neLat,neLng,activeFilter);
    }else{
	    loadApartData(level,swLat,swLng,neLat,neLng);
    } 
    
});

//
var markers = [];
var markerPosition= null;
let infoWindows = [];
var activeFilter = null; // 활성화된 필터 저장


// 활성화 버튼 클릭 리스너
document.addEventListener('DOMContentLoaded',function(){
	const buttons=document.querySelectorAll('#button-container button');
	buttons.forEach(button=>{
		button.addEventListener('click',function(){
			if(this.classList.contains('active')){
				this.classList.remove('active');
				activeFilter=null;
			} else{
				buttons.forEach(btn=>btn.classList.remove('active'));
				this.classList.add('active');
				activeFilter=this.textContent;
			}
			
			console.log('활성화된 필터:', activeFilter);
			// 필터에 따라 다른 함수 호출
            /* if (activeFilter) {
                loadFilteredData(level, swLat, swLng, neLat, neLng, activeFilter);
            } else {
            } */
               
			
            
            // 현재 지도 영역으로 데이터 다시 로드
            var level = map.getLevel();
            var bounds = map.getBounds();
            var sw = bounds.getSouthWest();
            var ne = bounds.getNorthEast();
            var swLat = sw.getLat();
            var swLng = sw.getLng();
            var neLat = ne.getLat();
            var neLng = ne.getLng();
            

          
            if(activeFilter){
            	loadFilteredData(level,swLat,swLng,neLat,neLng,activeFilter);
            }else{
				loadApartData(level, swLat, swLng, neLat, neLng);
            }
            // 필터에 따라 다른 함수 호출
            /* if (activeFilter) {
				
                loadFilteredData(level, swLat, swLng, neLat, neLng, activeFilter);
            } else {
            } */
		
                //loadApartData(level, swLat, swLng, neLat, neLng);
		});
		
	});
});


//필터링 아파트 데이터를 호출하는 함수
function loadFilteredData(level,swLat,swLng,neLat,neLng,activeFilter){
	
	var url='';
	if(activeFilter=='1억 미만' || activeFilter== '1억 ~ 5억' || activeFilter== '5억 ~ 10억' || activeFilter== '10억 이상'){
		url='/filter?activeFilter='+activeFilter+"&level="+level+"&swLat="+swLat+"&swLng="+swLng+"&neLat="+neLat+"&neLng="+neLng;
		console.log('가격 필터');
	}else if(activeFilter=='10평 미만' || activeFilter=='10평 ~ 20평' || activeFilter=='20평 ~ 30평' || activeFilter=='30평 ~ 40평' || activeFilter=='40평 이상'){
		url='/filter?activeFilter='+activeFilter+"&level="+level+"&swLat="+swLat+"&swLng="+swLng+"&neLat="+neLat+"&neLng="+neLng;
		console.log('평형 ');
	}else if(activeFilter=='신고가'){
		url='/filter?activeFilter='+activeFilter+"&level="+level+"&swLat="+swLat+"&swLng="+swLng+"&neLat="+neLat+"&neLng="+neLng;
		console.log('신고가 ');
	}else if(activeFilter=='하락거래'){
		url='/filter?activeFilter='+activeFilter+"&level="+level+"&swLat="+swLat+"&swLng="+swLng+"&neLat="+neLat+"&neLng="+neLng;
		console.log('하락거래');
	}
	
	//아파트 필터링 된 데이터를 로드하는 함수
	fetch(url+'&level='+level + "&swLat=" + swLat + "&swLng=" + swLng + "&neLat=" + neLat + "&neLng=" + neLng)
	.then(res => res.json())
    .then(data => {
        console.log('서버에서 받아온 데이터:', data);
        addMarkerAndInfowindow(data);
     	
    }); 
	
}

//기존 마커와 인포윈도우를 제거하고 json데이터를 받아 새로운 마커와 인포윈도우를 생성하는 함수 
function addMarkerAndInfowindow(data){
	// 기존 마커 제거
    markers.forEach(m => m.setMap(null));
    markers = [];

    //기존 인포윈도우 제거
    infoWindows.forEach(iw => iw.close());
    infoWindows = [];

    data.forEach(function(item) {
        console.log('아이템 정보:', item);
        
        // ✅ 좌표값 검증 - 유효한 좌표가 있는 경우만 마커 생성
        if (!item.latitude || !item.longitude || 
            item.latitude === 0 || item.longitude === 0 ||
            isNaN(item.latitude) || isNaN(item.longitude) ||
            // 서울시청 좌표 (37.5665, 126.9780) 근처 값들 제외
            (Math.abs(item.latitude - 37.5665) < 0.0001 && Math.abs(item.longitude - 126.9780) < 0.0001)) {
            
            console.log('유효하지 않은 좌표로 마커 생성 건너뜀:', item.latitude, item.longitude);
            return; // 이 아이템은 건너뛰고 다음으로
        }
        
        // 값 존재 여부 확인
        console.log('location:', item.location, 'avgPrice:', item.avgPrice, 'tradeCount:', item.tradeCount);

        // 마커 위치
        var markerPosition = new kakao.maps.LatLng(item.latitude, item.longitude);

        // 마커 생성
        var marker = new kakao.maps.Marker({
            position: markerPosition
        });

        // 지도에 마커 표시
        marker.setMap(map);
        markers.push(marker);
        
        // ✅ 가격 포맷팅 개선 - 만원 단위로 반올림
	    var formattedPrice = '정보없음';
	    if (item.avgPrice) {
	        // 만원 단위로 반올림 후 천단위 콤마 적용
	        var priceInManwon = Math.round(item.avgPrice);
	        formattedPrice = priceInManwon.toLocaleString() + '만원';
	    }
	    
	    
	    //
	    var location=null;
	    if(item.danji != null){
			location=item.danji;
	    }else{	
			location=item.location;
	    }

     	// 강제 스타일 적용한 인포윈도우
       // 템플릿 리터럴 대신 문자열 연결 사용
		var iwContent = '<div style="padding:10px; font-size:14px; background:white; color:black; border:1px solid #ccc;">' +
		    '<b style="color:#333;">' + (location || '위치정보없음') + '</b><br>' +
		    '<span>평균가격: ' + (formattedPrice || '정보없음') + '</span><br>' +
		    '<span>거래횟수: ' + (item.tradeCount || 0) + '</span>' +
		    '</div>';

        console.log('생성된 인포윈도우 HTML:', iwContent);
        
        var infowindow = new kakao.maps.InfoWindow({
            content: iwContent,
            removable: true
        });

        infoWindows.push(infowindow);

        // 마커 클릭 이벤트 - 클로저 문제 해결
        (function(marker, infowindow, itemData) {
            kakao.maps.event.addListener(marker, 'click', function() {
                // 모든 인포윈도우 닫기
                infoWindows.forEach(function(iw) {
                    iw.close();
                });

                console.log('인포윈도우 열기 시도 - 데이터:', itemData);
                infowindow.open(map, marker);
                openSidePanel(itemData);
            });
        })(marker, infowindow, item);
    });
	
}

//아파트 데이터를 로드하는 함수
//아파트 데이터를 로드하는 함수
function loadApartData(level, swLat, swLng, neLat, neLng) {
    fetch('/zoom?level=' + level + "&swLat=" + swLat + "&swLng=" + swLng + "&neLat=" + neLat + "&neLng=" + neLng)
    .then(res => res.json())
    .then(data => {
        console.log('서버에서 받아온 데이터:', data);

        //
        addMarkerAndInfowindow(data);
        
    })
    .catch(error => {
        console.error('데이터 로딩 중 오류 발생:', error);
    });
}

//side-panel
function openSidePanel(item) {
    console.log('패널 열기 - 아이템:', item);
    
	if(item.danji != null){
        document.getElementById('panel-title').innerText = item.danji;
        document.getElementById('panel-price').innerText = '평균가격: ' + (item.avgPrice).toLocaleString()+"만원";
        document.getElementById('panel-tradeCount').innerText = '거래횟수: ' + item.tradeCount;
       
     	// 버튼 텍스트와 클릭 이벤트 설정
        const panelButton = document.getElementById('panel-button');
        panelButton.innerText = '상세 정보 보기';
        
        // 기존 이벤트 리스너 제거 후 새로운 리스너 추가
        panelButton.onclick = function() {
            goToDetailPage(item.apartId);
        };
        
       // 차트와 거래내역 영역 표시
        document.getElementById('price-chart-container').style.display = 'block';
        document.getElementById('trade-list-container').style.display = 'block'; 
        
        //가격 그래프와 시세 내역 가져오고 출력 
        if(item.apartId!=null) {
           /*  getPriceGraph(item.apartId); */
          getApartTrade(item.apartId);
        }
    }
	
	if(item.danji == null){
		document.getElementById('panel-title').innerText = item.location;
	    document.getElementById('panel-price').innerText = '평균가격: ' + item.avgPrice;
	    document.getElementById('panel-tradeCount').innerText = '거래횟수: ' + item.tradeCount;
	    
	    // 지역 단위인 경우 차트와 거래내역 숨기기
        document.getElementById('price-chart-container').style.display = 'none';
        document.getElementById('trade-list-container').style.display = 'none';
	}
	
	//신고가
	if(item.maxPrice!=0 && item.maxPrice!=null && item.maxPrice !=undefined){
		document.getElementById('panel-maxprice').innerText='신고가:' + item.maxPrice;
	}
	//하락거래
	if(item.dropRate!=0 && item.dropRate!=null && item.dropRate !=undefined){
		document.getElementById('panel-dropRate').innerText=' 하락률:' + item.dropRate+'%';
	}
	
    const panel = document.getElementById('side-panel');
    panel.classList.add('active');

    // 지도 중심 이동 (옵션)
    map.setCenter(new kakao.maps.LatLng(item.latitude, item.longitude));
}

//아파트 상세 페이지로 이동하는 함수
function goToDetailPage(apartId) {
    if (!apartId) {
        alert('아파트 정보가 없습니다.');
        return;
    }
    
    console.log('상세 페이지로 이동 - apartId:', apartId);
    
    // apart_detail 페이지로 이동 (apartId를 파라미터로 전달)
    window.location.href = '/apart_detail?apartId=' + apartId;

}

// 닫기 버튼
document.getElementById('close-panel').addEventListener('click', function() {
    document.getElementById('side-panel').classList.remove('active');
});


//아파트 거래내역 리스트를 가져온다.
function getApartTrade(apartId){
    console.log('getApartTrade 호출 - apartId:', apartId);
    // 거래내역 데이터 AJAX 요청
    fetch('/trade-list?apartId=' + apartId)
    .then(response => response.json())
    .then(tradeData => {
        console.log('거래내역 데이터:', tradeData);

        const container = document.getElementById('trade-list');
        container.innerHTML = ""; // 초기화

        tradeData.forEach(function(item){
            var apartId = item.apartId;
            var sgg = item.sgg;
            var danji = item.danji;
            var bunji = item.bunji;
            var bonbun = item.bonbun;
            var bubun = item.bubun;
            var buildYear = item.buildYear;
            var roadName = item.roadName;
            var area = item.area;
            var contractYm = item.contractYm;
            var contractDay = item.contractDay;
            var price = item.price;
            var dong = item.dong;
            var floor = item.floor;
            var buyer = item.buyer;
            var seller = item.seller;
            var cancelReason = item.cancelReason;
            var dealType = item.dealType;
            var realtor = item.realtorLoc;
            var regDate = item.regDate;

            console.log('콘솔:', apartId);
            console.log('콘솔:', sgg);
            console.log('콘솔:', danji);
            console.log('콘솔:', price);
            console.log('취소날짜:',cancelReason);

            const tradeDiv = document.createElement("div");
            tradeDiv.classList.add("trade-list");

            // ✅ 템플릿 리터럴을 문자열 연결로 변경
            tradeDiv.innerHTML = 
                '<p>아파트아이디: ' + (apartId || '정보없음') + '</p>' +
                '<p>단지: ' + (danji || '정보없음') + '</p>' +
                '<p>계약일: ' + (contractYm || '') + '-' + (contractDay || '') + '</p>' +
                '<p>가격: ' + (price || '정보없음') + ' 만원</p>' +
                '<p>취소날짜: '+ (cancelReason || '정보없음' ) + '</p>' +
                '<hr/>';

            container.appendChild(tradeDiv);
            console.log('추가 후 container.innerHTML:', container.innerHTML);
        });

        // 거래내역 목록 표시
        displayTradeTable(tradeData);
    })
    .catch(error => {
        console.error('거래내역 로드 실패:', error);
        document.getElementById('trade-list').innerHTML = '<p>거래내역을 불러올 수 없습니다.</p>';
    });
}

//거래내역을 표로 표시하는 함수 - 가독성 개선
function displayTradeTable(tradeData) {
    const container = document.getElementById('trade-list');
    
    if (!tradeData || tradeData.length === 0) {
        container.innerHTML = '<p style="text-align: center; color: #999;">거래내역이 없습니다.</p>';
        return;
    }
    
    // 테이블 HTML 생성 - 스타일링 추가
    let tableHtml = '<table id="trade-table" style="width: 100%; border-collapse: collapse; font-size: 14px;">' +
        '<thead>' +
        '<tr style="background-color: #f5f5f5;">' +
        '<th style="padding: 12px 8px; border: 1px solid #ddd; text-align: center; font-weight: bold;">거래일</th>' +
        '<th style="padding: 12px 8px; border: 1px solid #ddd; text-align: center; font-weight: bold;">가격(만원)</th>' +
        '<th style="padding: 12px 8px; border: 1px solid #ddd; text-align: center; font-weight: bold;">면적(㎡)</th>' +
        '<th style="padding: 12px 8px; border: 1px solid #ddd; text-align: center; font-weight: bold;">층수</th>' +
        '<th style="padding: 12px 8px; border: 1px solid #ddd; text-align: center; font-weight: bold;">취소날짜</th>' +
        '</tr>' +
        '</thead>' +
        '<tbody>';

    // 거래내역 데이터를 최신순으로 정렬
    const sortedTrades = tradeData.sort((a, b) => {
        const dateA = new Date(a.contractYm + '-01');
        dateA.setDate(a.contractDay || 1);
        const dateB = new Date(b.contractYm + '-01');
        dateB.setDate(b.contractDay || 1);
        return dateB - dateA;
    });

    // 각 거래내역을 테이블 행으로 추가
    sortedTrades.forEach((trade, index) => {
        // 날짜 포맷팅
        let formattedDate = '정보없음';
        if (trade.contractYm && trade.contractDay) {
            const year = trade.contractYm.substring(0, 4);
            const month = trade.contractYm.substring(4, 6);
            const day = String(trade.contractDay).padStart(2, '0');
            formattedDate = year + '.' + month + '.' + day;
        }

        // 가격 포맷팅 (천단위 콤마)
        const formattedPrice = (trade.price || 0).toLocaleString();

        // 면적 포맷팅
        const formattedArea = trade.area ? parseFloat(trade.area).toFixed(1) : '0.0';

        // 층수
        const floor = trade.floor || '정보없음';
        
        //
        const cancelReason= trade.cancelReason || '정보없음';

        // 행 배경색 번갈아가며 적용
        const rowBgColor = index % 2 === 0 ? '#ffffff' : '#f9f9f9';

        // 테이블 행 추가 - 스타일링 개선
        tableHtml += '<tr style="background-color: ' + rowBgColor + ';">' +
            '<td style="padding: 10px 8px; border: 1px solid #ddd; text-align: center;">' + formattedDate + '</td>' +
            '<td style="padding: 10px 8px; border: 1px solid #ddd; text-align: right; color: #007bff; font-weight: bold;">' + formattedPrice + '</td>' +
            '<td style="padding: 10px 8px; border: 1px solid #ddd; text-align: center;">' + formattedArea + '</td>' +
            '<td style="padding: 10px 8px; border: 1px solid #ddd; text-align: center;">' + floor + '</td>' +
            '<td style="padding: 10px 8px; border: 1px solid #ddd; text-align: center;">' + cancelReason + '</td>' +
            '</tr>';
    });

    // 테이블 닫기
    tableHtml += '</tbody></table>';

    container.innerHTML = tableHtml;
}


//버튼 하위 토글

</script>

</body>
</html>