<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>홈 화면 - 하우스애널리틱스</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
        color: #333;
    }

    .hero-section {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 80px 0 100px 0;
        text-align: center;
        position: relative;
        overflow: hidden;
    }

    .hero-section::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 200"><polygon fill="rgba(255,255,255,0.1)" points="0,0 1000,0 1000,150 0,200"/></svg>');
        background-size: cover;
    }

    .hero-content {
        position: relative;
        z-index: 1;
        max-width: 800px;
        margin: 0 auto;
        padding: 0 20px;
    }

    .title {
        font-size: 48px;
        font-weight: 700;
        margin-bottom: 20px;
        text-shadow: 0 2px 10px rgba(0,0,0,0.3);
        line-height: 1.2;
    }

    .subtitle {
        font-size: 20px;
        font-weight: 300;
        margin-bottom: 50px;
        opacity: 0.9;
        line-height: 1.5;
    }

    .search-container {
        background: white;
        border-radius: 50px;
        padding: 8px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.1);
        max-width: 600px;
        margin: 0 auto;
        transition: transform 0.3s ease;
    }

    .search-container:hover {
        transform: translateY(-2px);
        box-shadow: 0 25px 80px rgba(0,0,0,0.15);
    }

    .search-form {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .search-input {
        flex: 1;
        border: none;
        padding: 20px 25px;
        font-size: 16px;
        background: transparent;
        outline: none;
        color: #333;
    }

    .search-input::placeholder {
        color: #999;
        font-weight: 400;
    }

    .search-btn {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border: none;
        padding: 18px 30px;
        border-radius: 40px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
    }

    .search-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(0,0,0,0.3);
    }

    .features-section {
        background: white;
        padding: 80px 0;
        margin-top: -50px;
        position: relative;
        z-index: 2;
        border-radius: 30px 30px 0 0;
    }

    .container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 20px;
    }

    .section-title {
        text-align: center;
        font-size: 32px;
        font-weight: 700;
        margin-bottom: 20px;
        color: #333;
    }

    .section-subtitle {
        text-align: center;
        font-size: 18px;
        color: #666;
        margin-bottom: 60px;
    }

    .features-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 30px;
        margin-bottom: 80px;
    }

    .feature-card {
        background: white;
        padding: 40px 30px;
        border-radius: 20px;
        text-align: center;
        box-shadow: 0 10px 40px rgba(0,0,0,0.1);
        transition: all 0.3s ease;
        border: 1px solid #f0f0f0;
    }

    .feature-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 20px 60px rgba(0,0,0,0.15);
    }

    .feature-icon {
        font-size: 48px;
        margin-bottom: 20px;
        display: block;
    }

    .feature-title {
        font-size: 24px;
        font-weight: 600;
        margin-bottom: 15px;
        color: #333;
    }

    .feature-description {
        color: #666;
        line-height: 1.6;
        font-size: 16px;
    }

    .quick-links {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-top: 40px;
    }

    .quick-link {
        display: block;
        padding: 20px;
        background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        color: white;
        text-decoration: none;
        border-radius: 15px;
        text-align: center;
        font-weight: 600;
        transition: all 0.3s ease;
        box-shadow: 0 5px 20px rgba(0,0,0,0.1);
    }

    .quick-link:hover {
        transform: translateY(-3px);
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    }

    .quick-link:nth-child(2) {
        background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    }

    .quick-link:nth-child(3) {
        background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
    }

    .quick-link:nth-child(4) {
        background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
    }

    @media (max-width: 768px) {
        .title {
            font-size: 36px;
        }
        
        .subtitle {
            font-size: 18px;
        }
        
        .search-input {
            padding: 15px 20px;
            font-size: 14px;
        }
        
        .search-btn {
            padding: 15px 25px;
            font-size: 14px;
        }
        
        .features-grid {
            grid-template-columns: 1fr;
        }
    }
</style>
</head>
<body>
<%@ include file="./header.jsp" %>

<section class="hero-section">
    <div class="hero-content">
        <h1 class="title">🏠 하우스애널리틱스</h1>
        <p class="subtitle">아파트 거래 데이터를 한눈에! 차트와 그래프로 보는 부동산 시장 분석</p>
        
        <div class="search-container">
            <form action="/apart_list" method="post" class="search-form">
                <input type="text" name="keyword" class="search-input" 
                       placeholder="아파트명, 지역명을 검색해보세요 (예: 래미안, 강남구)" />
                <button type="submit" class="search-btn">🔍 검색</button>
            </form>
        </div>
    </div>
</section>

<section class="features-section">
    <div class="container">
        <h2 class="section-title">데이터로 보는 부동산 시장</h2>
        <p class="section-subtitle">실시간 거래 정보와 트렌드 분석으로 똑똑한 부동산 투자를 시작하세요</p>
        
        <div class="features-grid">
            <div class="feature-card">
                <span class="feature-icon">📊</span>
                <h3 class="feature-title">차트 분석</h3>
                <p class="feature-description">
                    월별, 분기별 아파트 가격 변동을 직관적인 차트로 확인하고 
                    시장 트렌드를 한눈에 파악하세요.
                </p>
            </div>
            
            <div class="feature-card">
                <span class="feature-icon">🏆</span>
                <h3 class="feature-title">가격 랭킹</h3>
                <p class="feature-description">
                    지역별, 평수별 최고가 아파트 순위를 확인하고 
                    투자 가치가 높은 물건을 찾아보세요.
                </p>
            </div>
            
            <div class="feature-card">
                <span class="feature-icon">🗺️</span>
                <h3 class="feature-title">지도 분석</h3>
                <p class="feature-description">
                    지도 위에서 거래량과 가격 분포를 시각적으로 확인하고 
                    핫스팟 지역을 발견하세요.
                </p>
            </div>
        </div>
        
      
    </div>
</section>

</body>
</html>