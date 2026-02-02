<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>HUMIS 홈페이지</title>
    <meta name="viewport" content="width=device-width,initial-scale=1.0">
    <link rel="stylesheet" href="<c:url value='/resources/css/index.css'/>">
    <style>
    /* 비디오 백그라운드 스타일 */
    .bg-video {
        position: fixed;
        left: 0; top: 0;
        width: 110vw;
        height: 110vh;
        object-fit: cover;
        z-index: -1;
         opacity: 0.5;  /* 배경 흐림/밝기 조절 */
        pointer-events: none;
        background: #000;
    }
    body, header, main, footer {
        position: relative;
        z-index: 1;
    }
    </style>
</head>
<body>
    <!-- 💡 전체 백그라운드 비디오 -->
    <video class="bg-video" autoplay muted loop playsinline>
        <source src="<c:url value='/resources/video/자전거.mp4'/>" type="video/mp4">
        Your browser does not support the video tag.
    </video>

    <header>
        <div class="container">
            <a href="<c:url value='/'/>" class="logo-link">
                <img src="<c:url value='/resources/image/logo.png'/>" alt="HUMIS" class="logo-img">
                <!-- <span class="logo-text">HUMIS</span> -->
            </a>
            <nav>
                <div class="menu">
                    <a href="/erp/like_of_product.do">상품목록</a>
                    <a href="/erp/estimatewriter.do">견적/문의</a>
                    <a href="/erp/vis_form.do">기술지원(방문지원)</a>
                    <a href="/erp/faq.do">자주하는질문</a>
                </div>
                <a href="<c:url value='/login.do'/>" class="btn login">로그인</a>
            </nav>
        </div>
    </header>

    <main>
        <section class="hero">
            <h1>HUMIS ERP로<br>스마트한 업무 시작!</h1>
            <p>시작은 미약하였으나 그 끝은 창대하리라</p>
        </section>
    </main>

    <footer>
        <div class="container">
            <p>&copy; 2025 HUMIS. All rights reserved.</p>
            <p>
                대표자: 채희정 &nbsp;|&nbsp;
                사업자등록번호: [154-24-66729] &nbsp;|&nbsp;
                주소: 서울특별시 강남구 삼성동 청구@ 102동 505호
            </p>
            <p>
                연락처: 02-3481-7858/010-7406-7722 &nbsp;|&nbsp;
                이메일: heejung3481@gmail.com
            </p>
            <p style="margin-top: 10px; color: #7b8290;">
                본 웹사이트에 게시된 모든 콘텐츠의 저작권은 HUMIS에 있으며, 무단 복제 및 배포를 금합니다.
            </p>
        </div>
    </footer>
</body>
</html>
