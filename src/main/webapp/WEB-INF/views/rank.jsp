<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<%@ include file="./header.jsp" %>
<meta charset="UTF-8">
<title>아파트 시세 랭킹</title>
<style>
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
    }
</style>
</head>
<body>

<h2>아파트 최고가 순위</h2>

<table>
    <thead>
        <tr>
            <th>순위</th>
            <th>시군구</th>
            <th>단지명</th>
            <th>면적(㎡)</th>
            <th>가격(만원)</th>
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

</body>
</html>