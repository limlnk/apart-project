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
</style>

<body>
<%@ include file="./header.jsp" %>

<h2>map</h2>

<!-- 좌측 패널 -->
<div id="side-panel" class="side-panel">
  <button id="close-panel">X</button>
  <h2 id="panel-title"></h2>
  
  <p id="panel-price"></p>
  <div id="div-container">거래내역</div>
<p id="panel-tradeCount"></p>

 <!-- 시세 그래프 영역 -->
  <div id="price-chart-container" style="display: none;">
    <h3>시세 변동</h3>
    <canvas id="priceChart" width="300" height="150"></canvas>
  </div> 
  
  <!-- 거래내역 영역 -->
  <div id="trade-list-container" style="display: none;">
    <h3>거래내역</h3>
    <div id="trade-list" style="max-height: 400px; overflow-y: auto;">
      거래내역 테이블이 여기에 동적으로 추가됩니다
    </div>
  </div> 

</div>

<!-- 좌측 버튼 -->
<div id="button-container">
	<button>가격</button>
	<button>평형</button>
	<button>신고가</button>
	<button>하락거래</button>
</div>

<!-- 지도 영역 -->
<div id="map" style="width: 100%; height: 80vh;"></div>
<div>map</div>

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
	
    // 최대 줌 14 제한
    if(level > 14){
        map.setLevel(14);
        level = 14;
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
			
			// 필터에 따라 다른 함수 호출
            if (activeFilter) {
                loadFilteredData(level, swLat, swLng, neLat, neLng, activeFilter);
            } else {
                loadApartData(level, swLat, swLng, neLat, neLng);
            }
			
			console.log('활성화된 필터:', activeFilter);
            
            // 현재 지도 영역으로 데이터 다시 로드
            var level = map.getLevel();
            var bounds = map.getBounds();
            var sw = bounds.getSouthWest();
            var ne = bounds.getNorthEast();
            var swLat = sw.getLat();
            var swLng = sw.getLng();
            var neLat = ne.getLat();
            var neLng = ne.getLng();
            
            // 필터에 따라 다른 함수 호출
            if (activeFilter) {
                loadFilteredData(level, swLat, swLng, neLat, neLng, activeFilter);
            } else {
                loadApartData(level, swLat, swLng, neLat, neLng);
            }
		
		});
		
	});
});


//필터링 아파트 데이터를 호출하는 함수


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
         	
            data.forEach(function(item) {
                var latitude = item.latitude;
                var longitude = item.longitude;
                var location = item.location;
                var avgPrice = item.avgPrice;
                var tradeCount = item.tradeCount;
                var danji = item.danji;
                var apartId = item.apartId;
                
                console.log('아이템 정보:', item);

                // 마커 위치
                var markerPosition = new kakao.maps.LatLng(latitude, longitude); 

                // 마커 생성
                var marker = new kakao.maps.Marker({
                    position: markerPosition
                });

                // 지도에 마커 표시
                marker.setMap(map);
                markers.push(marker);
            
                //인포윈도우 설정
                // 인포윈도우 내용
                var iwContent = `
                    <div style="padding:10px; font-size:13px;">
                        <b>${location}</b><br>
                        평균가격: ${avgPrice}<br>
                        거래횟수: ${tradeCount}
                    </div>`;
                    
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
                        
                        infowindow.open(map, marker);
                        openSidePanel(itemData);
                    });
                })(marker, infowindow, item);
            });
          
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
        document.getElementById('panel-price').innerText = '평균가격: ' + item.avgPrice;
        document.getElementById('panel-tradeCount').innerText = '거래횟수: ' + item.tradeCount;
        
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
	
    const panel = document.getElementById('side-panel');
    panel.classList.add('active');

    // 지도 중심 이동 (옵션)
    map.setCenter(new kakao.maps.LatLng(item.latitude, item.longitude));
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
	        document.getElementById('div-container').innerHTML = `<p>거래아이디: ${tradeData[0].apartId}</p>`;
	        // 거래내역 목록 표시
	        displayTradeTable(tradeData);
	    })
	    .catch(error => {
	        console.error('거래내역 로드 실패:', error);
	        document.getElementById('trade-list').innerHTML = '<p>거래내역을 불러올 수 없습니다.</p>';
	    });
}

//거래내역을 표로 표시하는 함수
function displayTradeTable(tradeData) {
    const container = document.getElementById('trade-list');
    /* document.getElementById('div-container').innerHTML="<p>거래내역 목록 표시</p>" */
    /* document.getElementById('trade-list-container').innerHTML="<p>거래내역 목록 표시</p>" */
    if (!tradeData || tradeData.length === 0) {
        container.innerHTML = '<p style="text-align: center; color: #999;">거래내역이 없습니다.</p>';
        return;
    }
    
    // 테이블 HTML 생성
    let tableHtml = `
        <table id="trade-table">
            <thead>
                <tr>
                    <th>거래일</th> 
                    <th>가격(만원)</th> 
                    <th>면적(㎡)</th> 
                    <th>층수</th>
                </tr>
            </thead>
            <tbody>
    `;
    
    
    // 거래내역 데이터를 최신순으로 정렬
    const sortedTrades = tradeData.sort((a, b) => {
		//
		
    	
        // contractYm과 contractDay를 조합하여 날짜 비교
        const dateA = new Date(a.contractYm + '-01');
        dateA.setDate(a.contractDay || 1);
        const dateB = new Date(b.contractYm + '-01');
        dateB.setDate(b.contractDay || 1);
        return dateB - dateA; // 최신순 정렬
    });
    
    // 각 거래내역을 테이블 행으로 추가
    sortedTrades.forEach(trade => {
        // 날짜 포맷팅
        let formattedDate = '정보없음';
        if (trade.contractYm && trade.contractDay) {
            const year = trade.contractYm.substring(0, 4);
            const month = trade.contractYm.substring(4, 6);
            const day = String(trade.contractDay).padStart(2, '0');
            formattedDate = `${year}.${month}.${day}`;
        }
        
        // 가격 포맷팅 (천단위 콤마)
        const formattedPrice = (trade.price || 0).toLocaleString();
        
        // 면적 포맷팅
        const formattedArea = trade.area ? parseFloat(trade.area).toFixed(1) : '0.0';
        
        // 층수
        const floor = trade.floor || '정보없음';
        
        tableHtml += `
            <tr>
        
        		<td>${trade.area}</td>
                <td class="date-cell">${formattedDate}</td>
                <td class="price-cell">${formattedPrice}</td>
                <td>${formattedArea}</td>
                <td>${floor}</td>
            </tr>
        `;
    });
    
    tableHtml += `
            </tbody>
        </table>
    `;
    
    container.innerHTML = tableHtml;
} 

</script>

</body>
</html>