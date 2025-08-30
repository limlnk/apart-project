<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>홈 화면</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/resources/css/home.css'/>">
</head>
<body>
<%@ include file="./header.jsp" %>

<h2 class="title">홈 화면</h2>

<style>
body {
  font-family: 'Noto Sans KR', sans-serif;
  background-color: #f9f9f9;
  margin: 0;
  padding: 20px;
  text-align: center;
}

.title {
  color: #333;
  margin-bottom: 20px;
}

.search-box {
  background: #fff;
  padding: 20px;
  display: inline-block;
  border-radius: 12px;
  box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
}

.radio-group {
  margin-bottom: 15px;
}

.radio-group label {
  margin-right: 15px;
  font-weight: bold;
}

.search-input {
  padding: 10px;
  width: 200px;
  border: 1px solid #ddd;
  border-radius: 6px;
}

.search-btn {
  padding: 10px 20px;
  margin-left: 10px;
  background: #4CAF50;
  border: none;
  border-radius: 6px;
  color: white;
  font-weight: bold;
  cursor: pointer;
  transition: background 0.3s ease;
}

.search-btn:hover {
  background: #45a049;
}
</style>

<div class="search-box">
  <form action="/apart_list" method="post">
    <div class="radio-group">
      <label><input type="radio" name="choice" value="apart" checked="checked"> 아파트</label>
      <label><input type="radio" name="choice" value="villa"> 빌라</label>
      <label><input type="radio" name="choice" value="officetel"> 오피스텔</label>
    </div>

    <input type="text" name="keyword" class="search-input" placeholder="검색어 입력" />
    <button type="submit" class="search-btn">검색</button>
  </form>
</div>

</body>
</html>
