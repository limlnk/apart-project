<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
<%@ include file="./header.jsp" %>
<meta charset="UTF-8">
<title>아파트 시세 랭킹</title>
<style>
/* 기본 테이블 스타일 */
table {
    border-collapse: collapse;
    width: 100%;
    margin-top: 20px;
}

th, td {
    border: 1px solid #ddd;
    padding: 12px;
    text-align: left;
}

th {
    background-color: #f2f2f2;
    font-weight: bold;
    text-align: center;
}

tr:nth-child(even) {
    background-color: #f9f9f9;
}

tr:hover {
    background-color: #f5f5f5;
}

.rank {
    text-align: center;
    font-weight: bold;
    color: #d4691b;
}

.price {
    text-align: right;
    font-weight: bold;
    color: #2e8b57;
}

.area {
    text-align: right;
}

h2 {
    color: #333;
    border-bottom: 2px solid #4CAF50;
    padding-bottom: 10px;
    margin-bottom: 20px;
}

/* 레이아웃 스타일 */
.container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 20px;
}

.ranking-section {
    display: flex;
    gap: 30px;
    margin-bottom: 40px;
}

.ranking-card {
    flex: 1;
    background: #fff;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    padding: 20px;
}

.ranking-card h3 {
    color: #333;
    border-bottom: 2px solid #4CAF50;
    padding-bottom: 10px;
    margin-top: 0;
    margin-bottom: 20px;
    text-align: center;
}

/* 추가 랭킹 섹션 */
.additional-rankings {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
    gap: 30px;
    margin-top: 40px;
}

.additional-ranking-card {
    background: #fff;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    padding: 20px;
}

.additional-ranking-card h3 {
    color: #333;
    border-bottom: 2px solid #FF9800;
    padding-bottom: 10px;
    margin-top: 0;
    margin-bottom: 20px;
    text-align: center;
}

/* 반응형 디자인 */
@media (max-width: 768px) {
    .ranking-section {
        flex-direction: column;
        gap: 20px;
    }
    
    .additional-rankings {
        grid-template-columns: 1fr;
        gap: 20px;
    }
    
    .container {
        padding: 10px;
    }
}

/* 거래횟수 강조 */
.trade-count {
    text-align: center;
    font-weight: bold;
    color: #e91e63;
}

.avg-price {
    text-align: right;
    font-weight: bold;
    color: #2e8b57;
}
</style>
</head>
<body>

<div class="container">
    <h2>아파트 시세 종합 랭킹</h2>
    
    <!-- 상단 좌우 배치 섹션 -->
    <div class="ranking-section">
        <!-- 좌측: 최고가 순위 -->
        <div class="ranking-card">
            <h3>최고가 순위</h3>
            <table>
                <thead>
                    <tr>
                        <th>순위</th>
                        <th>시군구</th>
                        <th>단지명</th>
                        <th>면적(㎡)</th>
                        <th>가격</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="apartDto" items="${apartRankDtos}">
                    <tr>
                        <td class="rank">${apartDto.rankNum}위</td>
                        <td>${apartDto.sgg}</td>
                        <td>${apartDto.danji}</td>
                        <td class="area">${apartDto.area}㎡</td>
                        <td class="price">
                            <c:choose>
                                <c:when test="${apartDto.price >= 10000}">
                                    ${apartDto.price / 10000}억원
                                </c:when>
                                <c:otherwise>
                                    ${apartDto.price}만원
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <!-- 우측: 거래횟수 순위 -->
        <div class="ranking-card">
            <h3>거래횟수 순위</h3>
            <table>
                <thead>
                    <tr>
                        <th>순위</th>
                        <th>시군구</th>
                        <th>단지명</th>
                        <th>거래횟수</th>
                        <th>평균가격(만원)</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="apartDto" items="${apartTradeTopDtos}">
                    <tr>
                        <td class="rank">${apartDto.rankNum}위</td>
                        <td>${apartDto.sgg}</td>
                        <td>${apartDto.danji}</td>
                        <td class="trade-count">${apartDto.tradeCount}건</td>
                        <%-- <td class="avg-price">${apartDto.avgPrice}만원</td> --%>
                        <td><fmt:formatNumber value="${apartDto.avgPrice/10000 }" pattern="#,###0.0"/>억</td>
                    </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

   <%--  <!-- 하단: 추가 랭킹들 -->
    <div class="additional-rankings">
        <!-- 예시: 면적당 가격 순위 -->
        <div class="additional-ranking-card">
            <h3>면적당 단가 순위</h3>
            <table>
                <thead>
                    <tr>
                        <th>순위</th>
                        <th>단지명</th>
                        <th>㎡당 가격</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- 추가 데이터가 있을 때 사용 -->
                    <c:forEach var="pricePerAreaDto" items="${pricePerAreaDtos}">
                    <tr>
                        <td class="rank">${pricePerAreaDto.rankNum}위</td>
                        <td>${pricePerAreaDto.danji}</td>
                        <td class="price">${pricePerAreaDto.pricePerArea}만원/㎡</td>
                    </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <!-- 예시: 상승률 순위 -->
        <div class="additional-ranking-card">
            <h3>가격 상승률 순위</h3>
            <table>
                <thead>
                    <tr>
                        <th>순위</th>
                        <th>단지명</th>
                        <th>상승률</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- 추가 데이터가 있을 때 사용 -->
                    <c:forEach var="riseRateDto" items="${riseRateDtos}">
                    <tr>
                        <td class="rank">${riseRateDto.rankNum}위</td>
                        <td>${riseRateDto.danji}</td>
                        <td class="price">${riseRateDto.riseRate}%</td>
                    </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <!-- 예시: 지역별 평균가 순위 -->
        <div class="additional-ranking-card">
            <h3>지역별 평균가 순위</h3>
            <table>
                <thead>
                    <tr>
                        <th>순위</th>
                        <th>시군구</th>
                        <th>평균가격</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- 추가 데이터가 있을 때 사용 -->
                    <c:forEach var="regionAvgDto" items="${regionAvgDtos}">
                    <tr>
                        <td class="rank">${regionAvgDto.rankNum}위</td>
                        <td>${regionAvgDto.sgg}</td>
                        <td class="price">${regionAvgDto.avgPrice}만원</td>
                    </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div> --%>
    </div>
</div>

</body>
</html>