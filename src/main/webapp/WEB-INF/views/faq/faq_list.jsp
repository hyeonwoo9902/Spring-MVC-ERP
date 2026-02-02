<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>FAQ 게시판 (모달)</title>
    <link rel="stylesheet" href="<c:url value='/resources/css/index.css'/>">
    <link rel="stylesheet" href="/erp/resources/css/faq/faq.css">
    <script>
        function openModal(idx) {
            document.getElementById('faq-modal-back-'+idx).classList.add('modal-on');
        }
        function closeModal(idx) {
            document.getElementById('faq-modal-back-'+idx).classList.remove('modal-on');
        }
    </script>
</head>
<body>
<header>
    <div class="container">
        <a href="<c:url value='/'/>" class="logo-link">
            <img src="<c:url value='/resources/image/logo.png'/>" alt="HUMIS" class="logo-img">
        </a>
        <nav>
            <div class="menu">
                <a href="/erp/like_of_product.do">상품목록</a>
                <a href="/erp/estimatewriter.do">견적/문의</a>
                <a href="/erp/vis_form.do">기술지원(방문지원)</a>
                <a href="/erp/faq.do" class="on">자주하는질문</a>
            </div>
            <a href="<c:url value='/login.do'/>" class="btn login">로그인</a>
        </nav>
    </div>
</header>
<section class="faq-board-wrap">
    <div class="faq-title">FAQ 게시판</div>
    <table class="faq-table">
        <thead>
            <tr>
                <th style="width:60px;">번호</th>
                <th style="width:120px;">카테고리</th>
                <th>제목</th>
                <th style="width:90px;">작성자</th>
                <th style="width:110px;">날짜</th>
                <th style="width:70px;">조회수</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="faq" items="${faqList}" varStatus="status">
                <c:set var="realIdx" value="${startIndex + status.index}" />
                <tr>
                    <td>${faq.id}</td>
                    <td>${faq.category}</td>
                    <td class="faq-title-cell">
                        <a class="title-link" onclick="openModal(${realIdx})">${faq.title}</a>
                    </td>
                    <td>${faq.author}</td>
                    <td>${faq.date}</td>
                    <td>${faq.views}</td>
                </tr>
                <!-- 각 행마다 모달 -->
                <div class="modal-bg" id="faq-modal-back-${realIdx}">
                    <div class="modal-box">
                        <span class="modal-close" onclick="closeModal(${realIdx})">&times;</span>
                        <div class="modal-title">${faq.title}</div>
                        <div class="modal-info">
                            <span class="modal-label">카테고리:</span>${faq.category} /
                            <span class="modal-label">작성자:</span>${faq.author} /
                            <span class="modal-label">날짜:</span>${faq.date}
                        </div>
                        <div class="modal-info">
                            <span class="modal-label">조회수:</span>${faq.views}
                        </div>
                        <hr/>
                        <div class="modal-content">${faq.content}</div>
                    </div>
                </div>
            </c:forEach>
        </tbody>
    </table>
    <!-- 페이징 -->
    <div class="pagination">
        <c:forEach var="i" begin="1" end="${totalPages}">
            <c:choose>
                <c:when test="${i == currentPage}">
                    <b>[${i}]</b>
                </c:when>
                <c:otherwise>
                    <a href="?page=${i}">[${i}]</a>
                </c:otherwise>
            </c:choose>
        </c:forEach>
    </div>
</section>
<footer>
    <div>
        <p>&copy; 2025 HUMIS. All rights reserved.</p>
        <p>대표자: 채희정 &nbsp;|&nbsp; 사업자등록번호: [154-24-66729] &nbsp;|&nbsp; 주소: 서울특별시 강남구 삼성동 청구@ 102동 505호</p>
        <p>연락처: 02-3481-7858/010-7406-7722 &nbsp;|&nbsp; 이메일: heejung3481@gmail.com</p>
        <p>본 웹사이트에 게시된 모든 콘텐츠의 저작권은 HUMIS에 있으며, 무단 복제 및 배포를 금합니다.</p>
    </div>
</footer>
</body>
</html>
