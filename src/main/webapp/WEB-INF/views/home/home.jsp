<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>아파트 거래 정보</title>
<style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; }
    .container { max-width: 1200px; margin: 0 auto; padding: 20px; }
    .map-container { position: relative; }
</style>
</head>
<body>
<%@ include file="../header.jsp" %>

<div class="container">
    <h2 style="text-align: center; color: #333; margin-bottom: 30px;">🏢 아파트 거래 정보</h2>

    <!-- 사이드바 -->
    <div id="sidebar" style="position: fixed; left: -400px; top: 0; width: 400px; height: 100vh; 
                               background: white; box-shadow: 2px 0 10px rgba(0,0,0,0.1); 
                               transition: left 0.3s ease; z-index: 1000; overflow-y: auto;">
        <div style="padding: 20px; border-bottom: 2px solid #eee; background: #f8f9fa;">
            <h3 id="sidebar-title" style="margin: 0; color: #333;">아파트 거래 이력</h3>
            <button onclick="closeSidebar()" style="position: absolute; right: 15px; top: 15px; 
                                                    background: #dc3545; color: white; border: none; 
                                                    width: 30px; height: 30px; border-radius: 50%; 
                                                    font-size: 16px; cursor: pointer;">✕</button>
        </div>
        <div id="sidebar-content" style="padding: 20px;">
            <!-- 거래 이력이 여기에 표시됩니다 -->
        </div>
    </div>

    <!-- 사이드바 배경 (클릭시 닫기) -->
    <div id="sidebar-overlay" style="position: fixed; top: 0; left: 0; width: 100vw; height: 100vh; 
                                     background: rgba(0,0,0,0.5); display: none; z-index: 999;" 
         onclick="closeSidebar()"></div>

    <!-- 검색 버튼 -->
    <div style="text-align: center; margin: 20px 0;">
        <button onclick="getUserLocation()" 
                style="padding: 15px 30px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); 
                       color: white; border: none; border-radius: 25px; cursor: pointer; 
                       font-size: 16px; font-weight: bold; box-shadow: 0 4px 15px rgba(0,0,0,0.2);">
            🎯 내 주변 아파트 검색 (이번 달)
        </button>
    </div>

    <!-- 지도 -->
    <div class="map-container">
        <div id="map" style="width:100%; height:500px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0,0,0,0.1);"></div>
    </div>

    <!-- 데이터 수집 결과 통계 -->
    <c:if test="${success and totalCount > 0}">
        <div style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px; border-radius: 15px; margin: 20px 0;">
            <h3 style="margin: 0 0 15px 0; text-align: center;">📊 ${searchPeriod} 데이터 수집 결과</h3>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
                <div style="text-align: center; background: rgba(255,255,255,0.2); padding: 15px; border-radius: 10px;">
                    <div style="font-size: 28px; font-weight: bold; margin-bottom: 5px;">${totalCount}</div>
                    <div style="font-size: 14px; opacity: 0.9;">총 거래 건수</div>
                </div>
                <div style="text-align: center; background: rgba(255,255,255,0.2); padding: 15px; border-radius: 10px;">
                    <div style="font-size: 28px; font-weight: bold; margin-bottom: 5px;">${apartmentCount}</div>
                    <div style="font-size: 14px; opacity: 0.9;">아파트 단지 수</div>
                </div>
                <div style="text-align: center; background: rgba(255,255,255,0.2); padding: 15px; border-radius: 10px;">
                    <div style="font-size: 28px; font-weight: bold; margin-bottom: 5px;">1</div>
                    <div style="font-size: 14px; opacity: 0.9;">수집 기간 (월)</div>
                </div>
                <div style="text-align: center; background: rgba(255,255,255,0.2); padding: 15px; border-radius: 10px;">
                    <div style="font-size: 28px; font-weight: bold; margin-bottom: 5px;">
                        <c:choose>
                            <c:when test="${apartmentCount > 0}">
                                <fmt:formatNumber value="${totalCount / apartmentCount}" pattern="0.0"/>
                            </c:when>
                            <c:otherwise>0</c:otherwise>
                        </c:choose>
                    </div>
                    <div style="font-size: 14px; opacity: 0.9;">단지별 평균</div>
                </div>
            </div>
        </div>
    </c:if>

    <!-- 안내 메시지 -->
    <div style="background: #f8f9fa; border-left: 4px solid #007bff; padding: 15px; margin: 20px 0; border-radius: 5px;">
        <h4 style="margin: 0 0 10px 0; color: #007bff;">💡 사용 방법</h4>
        <ul style="margin: 0; padding-left: 20px; line-height: 1.6;">
            <li><strong>지도의 마커 클릭</strong> → 해당 아파트의 이번 달 모든 거래 이력 확인</li>
            <li><strong>좌측 사이드바</strong> → 최신 거래부터 과거 순으로 정렬</li>
            <li><strong>이번 달 데이터</strong> → 현재 월의 모든 거래 기록 포함</li>
            <li><strong>실시간 데이터</strong> → API를 통한 최신 거래 정보</li>
        </ul>
    </div>

    <!-- 에러 메시지 -->
    <c:if test="${not success}">
        <div style="background: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; margin: 20px 0;">
            <h4>❌ 오류 발생</h4>
            <p>${error}</p>
        </div>
    </c:if>

    <!-- 총 개수 표시 -->
    <c:if test="${success and totalCount > 0}">
        <div style="text-align: center; margin: 20px 0; padding: 15px; background-color: #e3f2fd; border-radius: 10px;">
            <h3 style="color: #1976d2; margin: 0;">📈 총 거래 건수: ${totalCount}건</h3>
        </div>
    </c:if>

</div>

<script type="text/javascript" src="//dapi.kakao.com/v2/maps/sdk.js?appkey=d1b3416f07275e5515d6e5f5f3fdb500"></script>

<script>
var container = document.getElementById('map');
var map = new kakao.maps.Map(container, {
    center: new kakao.maps.LatLng(37.5665, 126.9780),
    level: 5
});

// ✅ 아파트 데이터를 그룹별로 저장
var apartmentGroups = {};
<c:forEach var="entry" items="${apartmentGroups}">
    apartmentGroups['${entry.key}'] = [
        <c:forEach var="deal" items="${entry.value}" varStatus="dealStatus">
            {
                aptName: '${deal.aptName}',
                buildYear: '${deal.buildYear}',
                excluUseAr: '${deal.excluUseAr}',
                floor: '${deal.floor}',
                dealAmount: '${deal.dealAmount}',
                dealDate: '${deal.dealYear}.${deal.dealMonth}.${deal.dealDay}',
                address: '${deal.estateAgentSggNm} ${deal.umdNm} ${deal.jibun}',
                dealingGbn: '${deal.dealingGbn}',
                aptDong: '${deal.aptDong}'
            }<c:if test="${!dealStatus.last}">,</c:if>
        </c:forEach>
    ];
</c:forEach>

// 마커 데이터 (중복 제거된 위치별 마커)
var apartmentPositions = [];
var processedApartments = new Set();

<c:forEach var="item" items="${itemlist}" varStatus="status">
    <c:if test="${not empty item.x and not empty item.y}">
        var aptKey = '${item.aptName}_${item.umdNm}';
        if (!processedApartments.has(aptKey)) {
            processedApartments.add(aptKey);
            apartmentPositions.push({
                aptKey: aptKey,
                title: '${item.aptName}',
                latlng: new kakao.maps.LatLng(${item.y}, ${item.x}),
                aptName: '${item.aptName}',
                address: '${item.estateAgentSggNm} ${item.umdNm} ${item.jibun}'
            });
        }
    </c:if>
</c:forEach>

console.log('아파트 마커 개수:', apartmentPositions.length);
console.log('아파트 그룹 개수:', Object.keys(apartmentGroups).length);

// 마커 생성 및 클릭 이벤트
for (var i = 0; i < apartmentPositions.length; i++) {
    var marker = new kakao.maps.Marker({
        map: map,
        position: apartmentPositions[i].latlng,
        title: apartmentPositions[i].title
    });
    
    (function(marker, aptData) {
        kakao.maps.event.addListener(marker, 'click', function() {
            showApartmentHistory(aptData);
        });
    })(marker, apartmentPositions[i]);
}

// ✅ 아파트 거래 이력 사이드바 표시
function showApartmentHistory(aptData) {
    var aptKey = aptData.aptKey;
    var deals = apartmentGroups[aptKey] || [];
    
    document.getElementById('sidebar-title').textContent = aptData.aptName + ' 거래 이력';
    
    var contentHtml = '';
    
    if (deals.length > 0) {
        contentHtml += '<div style="margin-bottom: 20px; padding: 15px; background: #f8f9fa; border-radius: 8px;">';
        contentHtml += '<h4 style="margin: 0 0 10px 0; color: #333;">📍 ' + aptData.aptName + '</h4>';
        contentHtml += '<p style="margin: 0; color: #666; font-size: 14px;">📍 ' + aptData.address + '</p>';
        contentHtml += '<p style="margin: 5px 0 0 0; color: #666; font-size: 14px;">💼 총 ' + deals.length + '건의 거래</p>';
        contentHtml += '</div>';
        
        deals.forEach(function(deal, index) {
            contentHtml += '<div style="border: 1px solid #ddd; border-radius: 8px; padding: 15px; margin-bottom: 15px; background: white; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">';
            contentHtml += '<div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px;">';
            contentHtml += '<h5 style="margin: 0; color: #2c5aa0;">거래 ' + (index + 1) + '</h5>';
            contentHtml += '<span style="background: #e3f2fd; color: #1976d2; padding: 4px 8px; border-radius: 12px; font-size: 12px;">' + deal.dealingGbn + '</span>';
            contentHtml += '</div>';
            
            contentHtml += '<div style="margin: 8px 0;">';
            contentHtml += '<span style="color: #e74c3c; font-size: 18px; font-weight: bold;">' + deal.dealAmount + '만원</span>';
            contentHtml += '</div>';
            
            contentHtml += '<div style="font-size: 14px; color: #666; line-height: 1.4;">';
            contentHtml += '<div>📅 거래일: ' + deal.dealDate + '</div>';
            contentHtml += '<div>🏗️ 건축년도: ' + deal.buildYear + '년</div>';
            contentHtml += '<div>📐 전용면적: ' + deal.excluUseAr + '㎡</div>';
            contentHtml += '<div>🏠 층수: ' + deal.floor + '층</div>';
            if (deal.aptDong && deal.aptDong !== '') {
                contentHtml += '<div>🏢 동: ' + deal.aptDong + '</div>';
            }
            contentHtml += '</div>';
            contentHtml += '</div>';
        });
    } else {
        contentHtml += '<div style="text-align: center; color: #999; padding: 40px;">';
        contentHtml += '<h4>😔 거래 이력 없음</h4>';
        contentHtml += '<p>해당 아파트의 이번 달 거래 이력이 없습니다.</p>';
        contentHtml += '</div>';
    }
    
    document.getElementById('sidebar-content').innerHTML = contentHtml;
    
    // 사이드바 열기
    openSidebar();
}

function openSidebar() {
    document.getElementById('sidebar').style.left = '0px';
    document.getElementById('sidebar-overlay').style.display = 'block';
}

function closeSidebar() {
    document.getElementById('sidebar').style.left = '-400px';
    document.getElementById('sidebar-overlay').style.display = 'none';
}

// ✅ 수정된 사용자 위치 함수
function getUserLocation(){
    if(navigator.geolocation){
        navigator.geolocation.getCurrentPosition(
            function(position){
                var lat = position.coords.latitude;
                var lon = position.coords.longitude;
                
                console.log("사용자 위치 감지: ", lat, lon);
                
                // 로딩 메시지 표시
                alert("위치를 기반으로 아파트 데이터를 수집합니다. 잠시만 기다려주세요...");
                
                // 현재 페이지에 위치 파라미터를 추가하여 리다이렉트
                location.href = 'home?latitude=' + lat + '&longitude=' + lon;
            },
            function(error) {
                console.error("위치 정보를 가져올 수 없습니다:", error);
                alert("위치 정보를 가져올 수 없습니다. 기본 지역(종로구)으로 검색합니다.");
                location.href = 'home';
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

// 지도 범위를 아파트 위치들에 맞게 조정
if (apartmentPositions.length > 0) {
    var bounds = new kakao.maps.LatLngBounds();
    
    for (var i = 0; i < apartmentPositions.length; i++) {
        bounds.extend(apartmentPositions[i].latlng);
    }
    
    // 지도의 중심과 확대 수준을 재설정
    map.setBounds(bounds);
} else {
    // 데이터가 없을 때 사용자 위치로 이동
    if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(function(position) {
            var lat = position.coords.latitude;
            var lon = position.coords.longitude;
            
            var locPosition = new kakao.maps.LatLng(lat, lon);
            map.setCenter(locPosition);
            
            // 사용자 위치 마커
            var userMarker = new kakao.maps.Marker({
                position: locPosition,
                map: map,
                title: '현재 위치'
            });
            
            var userInfowindow = new kakao.maps.InfoWindow({
                content: '<div style="padding:10px; text-align:center;"><b>📍 현재 위치</b><br/>아파트 데이터가 없습니다.</div>',
                removable: true
            });
            
            kakao.maps.event.addListener(userMarker, 'click', function() {
                userInfowindow.open(map, userMarker);
            });
            
            console.log("사용자 위치: " + lat + ", " + lon);
        });
    }
}
</script>

</body>
</html>