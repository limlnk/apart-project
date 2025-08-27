<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>아파트 리스트</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/resources/css/apart_list.css'/>">
</head>
<body>
<%@ include file="./header.jsp" %>

<h2 class="title">아파트 검색 결과</h2>

<style>
body {
  font-family: 'Noto Sans KR', sans-serif;
  background-color: #f9f9f9;
  margin: 0;
  padding: 20px;
}

.title {
  text-align: center;
  color: #333;
  margin-bottom: 25px;
}

.apart-list {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 20px;
  padding: 0 10px;
}

.apart-card {
  background: #fff;
  border-radius: 12px;
  padding: 20px;
  box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
  cursor: pointer;
  transition: transform 0.2s ease, box-shadow 0.3s ease;
}

.apart-card:hover {
  transform: translateY(-5px);
  box-shadow: 0px 8px 18px rgba(0,0,0,0.15);
}

.apart-name {
  margin-top: 0;
  color: #2c3e50;
  font-size: 1.2em;
  font-weight: bold;
  margin-bottom: 10px;
}

.apart-card p {
  margin: 6px 0;
  font-size: 0.9em;
  color: #555;
}

.apart-card p span {
  font-weight: bold;
  color: #333;
}

.no-result {
  text-align: center;
  color: #888;
  font-size: 1.1em;
  margin-top: 40px;
}
</style>

<c:if test="${apartDtos != null && fn:length(apartDtos) > 0}">
    <div class="apart-list">
        <c:forEach var="apartDto" items="${apartDtos}">
            <div class="apart-card" onclick="location.href='apart_detail?apartId=${apartDto.apartId}'">
                <h3 class="apart-name">${apartDto.danji}</h3>
                <p><span>아파트 ID:</span> ${apartDto.apartId}</p>
                <p><span>시군구:</span> ${apartDto.sgg}</p>
                <p><span>번번:</span> ${apartDto.bonbun}</p>
                <p><span>부번:</span> ${apartDto.bubun}</p>
                <p><span>면적:</span> ${apartDto.area}㎡</p>
                <p><span>건축년도:</span> ${apartDto.buildYear}</p>
                <p><span>도로명:</span> ${apartDto.roadName}</p>
            </div>
        </c:forEach>
    </div>
</c:if>

<c:if test="${apartDtos == null || fn:length(apartDtos) == 0}">
    <p class="no-result">검색 결과가 없습니다.</p>
</c:if>

</body>
</html>