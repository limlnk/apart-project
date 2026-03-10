<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
// 현재 페이지 URL에서 페이지명 추출
String currentPage = request.getRequestURI();
String pageName = currentPage.substring(currentPage.lastIndexOf("/") + 1);

// 확장자 제거 (예: home.jsp -> home)
if(pageName.contains(".")) {
    pageName = pageName.substring(0, pageName.lastIndexOf("."));
}
%>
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
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
        background-color: #f8f9fa;
    }

    .header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        height: 70px;
        box-shadow: 0 4px 20px rgba(102, 126, 234, 0.3);
        position: relative;
        overflow: hidden;
    }

    .header::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: linear-gradient(135deg, rgba(255,255,255,0.1) 0%, rgba(255,255,255,0.05) 100%);
        backdrop-filter: blur(10px);
    }

    .header-container {
        max-width: 1200px;
        margin: 0 auto;
        display: flex;
        align-items: center;
        justify-content: space-between;
        height: 100%;
        padding: 0 30px;
        position: relative;
        z-index: 1;
    }

    .logo {
        display: flex;
        align-items: center;
        gap: 12px;
        font-size: 20px;
        font-weight: 700;
        color: white;
        text-decoration: none;
        transition: all 0.3s ease;
        text-shadow: 0 2px 10px rgba(0,0,0,0.2);
    }

    .logo:hover {
        transform: scale(1.05);
        text-shadow: 0 4px 20px rgba(0,0,0,0.3);
    }

    .logo-icon {
        font-size: 24px;
        filter: drop-shadow(0 2px 4px rgba(0,0,0,0.2));
    }

    .nav-center {
        display: flex;
        gap: 0;
        background: rgba(255, 255, 255, 0.15);
        padding: 8px;
        border-radius: 50px;
        backdrop-filter: blur(20px);
        border: 1px solid rgba(255, 255, 255, 0.2);
    }

    .nav-center a {
        color: rgba(255, 255, 255, 0.9);
        text-decoration: none;
        font-size: 14px;
        font-weight: 600;
        padding: 12px 20px;
        border-radius: 40px;
        position: relative;
        transition: all 0.3s ease;
        white-space: nowrap;
    }

    .nav-center a:hover {
        color: white;
        background: rgba(255, 255, 255, 0.2);
        transform: translateY(-1px);
        box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    }

    .nav-center a.active {
        background: rgba(255, 255, 255, 0.9);
        color: #667eea;
        font-weight: 700;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        transform: translateY(-1px);
    }

    .nav-center a.active::before {
        content: '';
        position: absolute;
        top: -2px;
        left: -2px;
        right: -2px;
        bottom: -2px;
        background: linear-gradient(135deg, #667eea, #764ba2);
        border-radius: 42px;
        z-index: -1;
        animation: activeGlow 2s ease-in-out infinite alternate;
    }

    @keyframes activeGlow {
        from {
            box-shadow: 0 0 5px rgba(102, 126, 234, 0.5);
        }
        to {
            box-shadow: 0 0 20px rgba(118, 75, 162, 0.8), 0 0 30px rgba(102, 126, 234, 0.5);
        }
    }

    .nav-center a.active:hover {
        background: white;
        transform: translateY(-2px);
    }

    .content-area {
        min-height: calc(100vh - 70px);
    }

    /* 반응형 디자인 */
    @media (max-width: 768px) {
        .header {
            height: 60px;
        }
        
        .header-container {
            padding: 0 20px;
        }
        
        .logo {
            font-size: 18px;
        }
        
        .nav-center {
            gap: 5px;
            padding: 4px;
        }
        
        .nav-center a {
            padding: 8px 12px;
            font-size: 12px;
        }
    }

    @media (max-width: 480px) {
        .nav-center {
            display: none;
        }
        
        .header-container {
            justify-content: center;
        }
    }
</style>
</head>
<body>

<header class="header">
    <div class="header-container">
        <!-- 좌측 로고 -->
        <a href="home" class="logo">
            <span class="logo-icon">🏠</span>
            <span>하우스애널리틱스</span>
        </a>

        <!-- 중앙 메뉴 -->
        <nav class="nav-center">
            <a href="home" class="<%= pageName.equals("home") ? "active" : "" %>">HOME</a>
            <a href="map" class="<%= pageName.equals("map") ? "active" : "" %>">지도</a>
            <a href="chart" class="<%= pageName.equals("chart") ? "active" : "" %>">차트분석</a>
            <a href="graph" class="<%= pageName.equals("graph") ? "active" : "" %>">그래프분석</a>
            <a href="rank" class="<%= pageName.equals("rank") ? "active" : "" %>">랭킹</a>
            <%-- <a href="upload_excel" class="<%= pageName.equals("upload_excel") ? "active" : "" %>">업로드</a> --%>
        </nav>
    </div>
</header>

<script>
// JavaScript로도 active 상태 관리 가능 (선택사항)
document.addEventListener('DOMContentLoaded', function() {
    const navLinks = document.querySelectorAll('.nav-center a');
    const currentPath = window.location.pathname;

    navLinks.forEach(link => {
        const href = link.getAttribute('href');
        if (currentPath.includes(href)) {
            // 기존 active 클래스 제거
            navLinks.forEach(l => l.classList.remove('active'));
            // 현재 링크에 active 클래스 추가
            link.classList.add('active');
        }
    });
});
</script>

</body>
</html>