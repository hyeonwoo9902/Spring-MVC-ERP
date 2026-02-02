<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>베스트 상품</title>
    <link rel="stylesheet" href="<c:url value='/resources/css/index.css'/>">
    <link rel="stylesheet" href="/erp/resources/css/likeofproduct/likeofproduct.css">

    <script>
        // 모달 열기/닫기 함수 (상품 index 기반)
        function openModal(idx) {
            document.getElementById('modal-back-'+idx).classList.add('modal-on');
        }
        function closeModal(idx) {
            document.getElementById('modal-back-'+idx).classList.remove('modal-on');
        }
    </script>
</head>
<body>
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
    <!-- 베스트상품 2열 카드 그리드 + 모달 포함 (전체 가운데 wrap) -->
    <section class="center-wrap">
        <div class="best-list-title">베스트 상품목록</div>
        <div class="best-grid">
            <c:forEach var="product" items="${bestProductList}" varStatus="status">
                <!-- 카드 -->
                <div class="best-card" onclick="openModal(${status.index})">
                    <div class="best-badge">BEST</div>
                    <div class="best-rank">${status.index+1}</div>
                    <div class="best-card-img">
                        <img src="${product.img}" alt="${product.name}" />
                    </div>
                    <div class="best-card-info">
                        <div class="best-card-title">${product.name}</div>
                        <div class="best-card-price">판매가:
                            <c:choose>
                                <c:when test="${not empty product.price}">
                                    <span>${product.price}원</span>
                                </c:when>
                                <c:otherwise>
                                    별도문의
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="best-card-badges">
                            <c:if test="${not empty product.badge}">
                                <span class="badge-${product.badge}">${product.badge}</span>
                            </c:if>
                            <c:if test="${not empty product.badge2}">
                                <span class="badge-${product.badge2}">${product.badge2}</span>
                            </c:if>
                        </div>
                        <div class="best-card-desc">${product.desc}</div>
                    </div>
                </div>
                <!-- 카드마다 모달(팝업) HTML -->
                <div class="modal-back" id="modal-back-${status.index}">
                    <div class="modal-box">
                        <span class="modal-close" onclick="closeModal(${status.index})">&times;</span>
                        <img class="modal-img" src="${product.img}" alt="${product.name}" />
                        <div class="modal-title">${product.name}</div>
                        <div class="modal-badges">
                            <c:if test="${not empty product.badge}">
                                <span class="badge-${product.badge}">${product.badge}</span>
                            </c:if>
                            <c:if test="${not empty product.badge2}">
                                <span class="badge-${product.badge2}">${product.badge2}</span>
                            </c:if>
                        </div>
                        <div class="modal-price">
                            <c:choose>
                                <c:when test="${not empty product.price}">
                                    ${product.price}원
                                </c:when>
                                <c:otherwise>별도문의</c:otherwise>
                            </c:choose>
                        </div>
                        <div class="modal-desc">${product.desc}</div>
                        <c:if test="${not empty product.spec}">
                            <div class="modal-spec">
                                <b>주요스펙:</b><br/>
                                <c:out value="${product.spec}" />
                            </div>
                        </c:if>
                        <c:if test="${not empty product.link}">
                            <div class="modal-link">
                                <a href="${product.link}" target="_blank">상세페이지 바로가기</a>
                            </div>
                        </c:if>
                    </div>
                </div>
            </c:forEach>
        </div>
    </section>
    <!-- 푸터 -->
    <footer>
        <div>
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
            <p>
                본 웹사이트에 게시된 모든 콘텐츠의 저작권은 HUMIS에 있으며, 무단 복제 및 배포를 금합니다.
            </p>
        </div>
    </footer>
</body>
</html>
