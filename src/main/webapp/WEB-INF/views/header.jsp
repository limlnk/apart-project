<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>아파트 시세 조회 시스템</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }
    
    body {
        font-family: Arial, sans-serif;
        background-color: #ffffff;
    }
    
    .header {
        background-color: #4285f4;
        color: white;
        height: 60px;
        border-bottom: 1px solid #ddd;
    }
    
    .header-container {
        max-width: 1200px;
        margin: 0 auto;
        display: flex;
        align-items: center;
        justify-content: space-between;
        height: 100%;
        padding: 0 20px;
    }
    
    .logo {
        display: flex;
        align-items: center;
        gap: 8px;
        font-size: 18px;
        font-weight: bold;
        color: white;
        text-decoration: none;
    }
    
    .nav-center {
        display: flex;
        gap: 30px;
    }
    
    .nav-center a {
        color: white;
        text-decoration: none;
        font-size: 14px;
        font-weight: 500;
        padding: 8px 0;
    }
    
    .nav-center a:hover {
        text-decoration: underline;
    }
    
    .nav-center a.active {
        font-weight: bold;
        border-bottom: 2px solid white;
    }
    
    .nav-right {
        display: flex;
        align-items: center;
        gap: 20px;
    }
    
    .nav-right a {
        color: white;
        text-decoration: none;
        font-size: 14px;
        padding: 6px 12px;
        border: 1px solid rgba(255,255,255,0.3);
        border-radius: 4px;
    }
    
    .nav-right a:hover {
        background-color: rgba(255,255,255,0.1);
    }
    
    .dropdown-btn {
        background-color: white;
        color: #4285f4;
        font-weight: bold;
        padding: 8px 16px;
        border-radius: 20px;
        text-decoration: none;
    }
    
    .dropdown-btn:hover {
        background-color: #f0f0f0;
    }
    
    .content-area {
        padding: 20px;
    }
</style>
</head>
<body>

<header class="header">
    <div class="header-container">
        <!-- 좌측 로고 -->
        <a href="home" class="logo">
            <span>🏠</span>
            <span>아실</span>
        </a>
        
        <!-- 중앙 메뉴 -->
        <nav class="nav-center">
            <a href="home">HOME</a>
            <a href="map">지도HOME</a>
            <a href="chart" class="active">순위분석</a>
            <a href="graph">가격분석</a>
            <a href="rank">인근매물</a>
            <a href="upload_excel">업종분석</a>
        </nav>
        
        <!-- 우측 메뉴 -->
        <div class="nav-right">
            <a href="#">월세조회</a>
            <a href="#">가격정보</a>
            <a href="#">가격정보</a>
            <a href="#" class="dropdown-btn">더보기 ▼</a>
        </div>
    </div>
</header>

<div class="content-area">
    <!-- 여기에 각 페이지의 컨텐츠가 들어갑니다 -->
</div>

</body>
</html>