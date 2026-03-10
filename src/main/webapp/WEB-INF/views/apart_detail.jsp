<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>

<script src="https://cdn.jsdelivr.net/npm/chart.js@3.7.0/dist/chart.min.js"></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<%@ include file="./header.jsp" %>

<meta charset="UTF-8">
<title>아파트 상세정보</title>
<style>

    body {
        font-family: 'Malgun Gothic', Arial, sans-serif;
        line-height: 1.6;
        margin: 0;
        padding: 0px;
        background-color: #f8f9fa;
    }

    .container {
        max-width: 1400px;
        margin: 0 auto;
        background-color: white;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        padding: 30px;
    }

    h2 {
        color: #2c3e50;
        text-align: center;
        margin-bottom: 40px;
        font-size: 2.2em;
        border-bottom: 3px solid #3498db;
        padding-bottom: 15px;
    }

    .section-title {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 15px 25px;
        margin: 30px 0 20px 0;
        border-radius: 8px;
        font-size: 1.4em;
        font-weight: bold;
        box-shadow: 0 3px 10px rgba(0,0,0,0.15);
    }

    /* 테이블 공통 스타일 */
    table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 30px;
        background-color: white;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 3px 15px rgba(0,0,0,0.08);
    }

    th {
        background: linear-gradient(135deg, #74b9ff 0%, #0984e3 100%);
        color: white;
        padding: 15px 12px;
        text-align: center;
        font-weight: 600;
        font-size: 1em;
        border: none;
    }

    td {
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #e9ecef;
        vertical-align: middle;
    }

    /* 기본정보 테이블 */
    .basic-info-table th {
        background: linear-gradient(135deg, #00b894 0%, #00a085 100%);
        width: 20%;
    }

    .basic-info-table td {
        background-color: #f8f9fa;
        font-weight: 500;
        color: #2c3e50;
    }

    .basic-info-table tr:nth-child(even) td {
        background-color: #e9ecef;
    }

    /* 거래내역 테이블 */
    .transaction-table th {
        background: linear-gradient(135deg, #e17055 0%, #d63031 100%);
        font-size: 0.95em;
        padding: 12px 8px;
    }

    .transaction-table td {
        font-size: 0.9em;
        padding: 10px 8px;
    }

    .transaction-table tr:hover {
        background-color: #fff5f5;
        transition: background-color 0.3s ease;
    }

    .transaction-table tr:nth-child(even) {
        background-color: #f8f9fa;
    }

    .transaction-table tr:nth-child(even):hover {
        background-color: #fff5f5;
    }

    /* 가격 컬럼 강조 */
    .price-cell {
        background-color: #ffe8e8 !important;
        font-weight: bold;
        color: #d63031;
        font-size: 1em !important;
    }

    .transaction-table tr:hover .price-cell {
        background-color: #ffd6d6 !important;
    }

    /* 헤더 번호 */
    .table-count {
        font-size: 0.9em;
        color: rgba(255,255,255,0.9);
        font-weight: normal;
    }

    /* 에러 메시지 */
    .error-message {
        background: linear-gradient(135deg, #ff7675 0%, #d63031 100%);
        color: white;
        padding: 25px;
        text-align: center;
        border-radius: 12px;
        font-size: 1.3em;
        font-weight: bold;
        box-shadow: 0 4px 15px rgba(255, 118, 117, 0.4);
    }

    /* 반응형 테이블 */
    .table-responsive {
        overflow-x: auto;
        margin-bottom: 20px;
    }

    /* 모바일 반응형 */
    @media (max-width: 768px) {
        .container {
            padding: 15px;
            margin: 10px;
        }
        
        h2 {
            font-size: 1.8em;
        }
        
        .section-title {
            font-size: 1.2em;
            padding: 12px 15px;
        }
        
        th, td {
            padding: 8px 6px;
            font-size: 0.85em;
        }
        
        .transaction-table th,
        .transaction-table td {
            font-size: 0.8em;
            padding: 8px 4px;
        }
    }

    /* 스크롤바 스타일링 */
    .table-responsive::-webkit-scrollbar {
        height: 8px;
    }

    .table-responsive::-webkit-scrollbar-track {
        background: #f1f1f1;
        border-radius: 4px;
    }

    .table-responsive::-webkit-scrollbar-thumb {
        background: #c1c1c1;
        border-radius: 4px;
    }

    .table-responsive::-webkit-scrollbar-thumb:hover {
        background: #a8a8a8;
    }
</style>
</head>
<body>

<div class="container">
    <h2>🏢 아파트 상세정보</h2>
    
    <c:if test="${apartFlatDtos != null && fn:length(apartFlatDtos) > 0}">
        <c:set var="firstApart" value="${apartFlatDtos[0]}"/>

        <!-- 아파트 기본정보 -->
        <div class="section-title">🏠 아파트 기본정보</div>
        <table class="basic-info-table">
            <tr>
                <th>시군구</th>
                <td>${firstApart.sgg}</td>
                <th>번지</th>
                <td>${firstApart.bunji}</td>
            </tr>
            <tr>
                <th>본번</th>
                <td>${firstApart.bonbun}</td>
                <th>부번</th>
                <td>${firstApart.bubun}</td>
            </tr>
            <tr>
                <th>단지명</th>
                <td>${firstApart.danji}</td>
                <th>면적</th>
                <td>${firstApart.area}㎡</td>
            </tr>
            <tr>
                <th>건축년도</th>
                <td>${firstApart.buildYear}년</td>
                <th>도로명</th>
                <td>${firstApart.roadName}</td>
            </tr>
        </table>

        <!-- 아파트 거래내역 -->
        <div class="section-title">📊 아파트 매매 거래내역 <span class="table-count">(총 ${fn:length(apartFlatDtos)}건)</span></div>
        <div class="table-responsive">
            <table class="transaction-table">
                <thead>           	
                    <tr>
                        <th>번호</th>
                        <!--<th>거래 ID</th>-->
                       	<th>면적</th>
                        <th>계약년월</th>
                        <th>계약일</th>
                        <th>거래가격</th>
                        <th>동</th>
                        <th>층</th>
                        <th>구매자</th>
                        <th>판매자</th>
                        <th>취소날짜</th>
                        <th>거래유형</th>
                        <th>중개사소재지</th>
                        <th>등기일자</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="apartFlatDto" items="${apartFlatDtos}" varStatus="status">
                        <tr>
                            <td><strong>${status.index + 1}</strong></td>
                            <!--<td>${apartFlatDto.apartOrderId}</td>-->
                            <td>${apartFlatDto.area }㎡</td>
                            <td>${apartFlatDto.contractYm}</td>
                            <td>${apartFlatDto.contractDay}일</td>
                            <td class="price-cell">💰 ${apartFlatDto.price}만원</td>
                            <td>${apartFlatDto.dong}</td>
                            <td>${apartFlatDto.floor}층</td>
                            <td>${apartFlatDto.buyer}</td>
                            <td>${apartFlatDto.seller}</td>
                            <td>${apartFlatDto.cancelReason}</td>
                            <td>${apartFlatDto.dealType}</td>
                            <td>${apartFlatDto.realtorLoc}</td>
							<!---->
                            <td>${apartFlatDto.regDate}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>

    <c:if test="${apartFlatDtos == null}">
        <div class="error-message">
            ⚠️ 데이터를 불러올 수 없습니다.
        </div>
    </c:if>


	<!-- 여기다 평형별 단가 차트 -->
	<div class="col-md-6 mb-4">
		<div class="card">
			<div class="card-header">
				<h5>아파트 평형별 단가 차트</h5>
			</div>
			<div class="card-body">
				<canvas id="myChart" width="400" height="400"></canvas>			
			</div>
		</div>
	</div>
	
	
</div>

<script>
const apartAreaTradeData=JSON.parse('${apartAreaTradeJson}');
const areaArea=apartAreaTradeData.map(function(a){
	return (a.area/3.3).toFixed(1)+"평";
});
const areaPyeongPrice=apartAreaTradeData.map(function(a){
	return a.pyeongPrice;
});

const ctx=document.getElementById('myChart').getContext('2d');
const myChart=new Chart(ctx,{
	type: 'bar',		
	data:{
		labels: areaArea,
		datasets:[{
			label: '아파트 평형별 단가 차트',
			data:areaPyeongPrice,
			backgroundColor:[
				'rgba(255,199,132,1.0)',
				'rgba(255,99,132,0.2)',
				'rgba(255,99,132,0.2)',
				'rgba(255,99,132,1.0)',
				'rgba(255,99,132,0.5)',
				'#0000ff'
			],
			borderColor:[
				'rgba(200,99,232,1.0)',
				'rgba(200,199,9,1.0)',
				'rgba(200,199,50,1.0)',
				'rgba(200,199,100,1.0)',
				'rgba(200,199,150,1.0)',
				'rgba(200,199,232,1.0)',
				
			],
			borderWidth:3
		
		}]
	},
	options:{
		scales:{
			y:{
				beginAtzero:true
			}	
		}	
	}
	

});

</script>

</body>
</html>