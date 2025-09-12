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
        min-height: 100vh;
        display: flex;
        flex-direction: column;
    }

    .main-content {
        flex: 1;
        padding: 20px;
    }

    .footer {
        background-color: #2c3e50;
        color: #ecf0f1;
        padding: 40px 0 20px 0;
        margin-top: auto;
    }

    .footer-container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 20px;
    }

    .footer-content {
        display: flex;
        justify-content: space-between;
        flex-wrap: wrap;
        gap: 40px;
        margin-bottom: 30px;
    }

    .footer-section {
        flex: 1;
        min-width: 250px;
    }

    .footer-section h3 {
        color: #3498db;
        font-size: 18px;
        margin-bottom: 15px;
        border-bottom: 2px solid #3498db;
        padding-bottom: 5px;
    }

    .footer-section ul {
        list-style: none;
    }

    .footer-section ul li {
        margin-bottom: 8px;
    }

    .footer-section ul li a {
        color: #bdc3c7;
        text-decoration: none;
        transition: color 0.3s;
    }

    .footer-section ul li a:hover {
        color: #3498db;
    }

    .footer-section p {
        color: #bdc3c7;
        line-height: 1.6;
        margin-bottom: 10px;
    }

    .footer-bottom {
        border-top: 1px solid #34495e;
        padding-top: 20px;
        text-align: center;
    }

    .footer-bottom-content {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 20px;
    }

    .copyright {
        color: #95a5a6;
        font-size: 14px;
    }

    .footer-links {
        display: flex;
        gap: 20px;
    }

    .footer-links a {
        color: #95a5a6;
        text-decoration: none;
        font-size: 14px;
        transition: color 0.3s;
    }

    .footer-links a:hover {
        color: #3498db;
    }

    .social-links {
        display: flex;
        gap: 15px;
    }

    .social-links a {
        color: #95a5a6;
        font-size: 20px;
        transition: color 0.3s;
    }

    .social-links a:hover {
        color: #3498db;
    }

    .contact-info {
        background-color: #34495e;
        padding: 15px;
        border-radius: 5px;
        margin-top: 15px;
    }

    .contact-info strong {
        color: #3498db;
    }
</style>
</head>
<body>

<hr />

<footer class="footer">
    <div class="footer-container">
        <div class="footer-content">
            <!-- 서비스 정보 -->
            <div class="footer-section">
                <h3>🏠 서비스 정보</h3>
                <ul>
                    <li><a href="about">서비스 소개</a></li>
                    <li><a href="features">주요 기능</a></li>
                    <li><a href="pricing">이용 요금</a></li>
                    <li><a href="api">API 서비스</a></li>
                    <li><a href="mobile">모바일 앱</a></li>
                </ul>
            </div>

            <!-- 부동산 정보 -->
            <div class="footer-section">
                <h3>📊 부동산 정보</h3>
                <ul>
                    <li><a href="market-trend">시장 동향</a></li>
                    <li><a href="price-analysis">가격 분석</a></li>
                    <li><a href="area-info">지역 정보</a></li>
                    <li><a href="investment-guide">투자 가이드</a></li>
                    <li><a href="news">부동산 뉴스</a></li>
                </ul>
            </div>

            <!-- 고객 지원 -->
            <div class="footer-section">
                <h3>💬 고객 지원</h3>
                <ul>
                    <li><a href="help">도움말</a></li>
                    <li><a href="faq">자주 묻는 질문</a></li>
                    <li><a href="contact">문의하기</a></li>
                    <li><a href="report">오류 신고</a></li>
                    <li><a href="suggestion">개선 제안</a></li>
                </ul>
                
                <div class="contact-info">
                    <p><strong>고객센터:</strong> 1588-0000</p>
                    <p><strong>운영시간:</strong> 평일 09:00~18:00</p>
                    <p><strong>이메일:</strong> help@apartprice.co.kr</p>
                </div>
            </div>

            <!-- 회사 정보 -->
            <div class="footer-section">
                <h3>🏢 회사 정보</h3>
                <p><strong>아파트시세조회(주)</strong></p>
                <p>서울특별시 강남구 테헤란로 123</p>
                <p>대표이사: 홍길동</p>
                <p>사업자등록번호: 123-45-67890</p>
                <p>통신판매업신고번호: 2024-서울강남-0123</p>
                
                <div class="social-links">
                    <a href="#" title="페이스북">📘</a>
                    <a href="#" title="인스타그램">📷</a>
                    <a href="#" title="유튜브">📺</a>
                    <a href="#" title="블로그">📝</a>
                </div>
            </div>
        </div>

        <div class="footer-bottom">
            <div class="footer-bottom-content">
                <div class="copyright">
                    © 2024 아파트시세조회(주). All rights reserved.
                </div>
                
                <div class="footer-links">
                    <a href="terms">이용약관</a>
                    <a href="privacy">개인정보처리방침</a>
                    <a href="sitemap">사이트맵</a>
                </div>
            </div>
        </div>
    </div>
</footer>

</body>
</html>