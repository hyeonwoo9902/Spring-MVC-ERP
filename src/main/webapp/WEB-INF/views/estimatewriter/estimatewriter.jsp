<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>    

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>견적/문의 신청</title>
    <link rel="stylesheet" href="<c:url value='/resources/css/index.css'/>">
   	<link rel="stylesheet" href="<c:url value='/resources/css/estimatewriter/estimatewriter.css'/>">
   	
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
    <div class="main-content">
        <!-- 견적/문의 입력 폼 (파일 첨부, 개인정보 동의 포함) -->
        <form class="estimate-form-wrap" method="post" enctype="multipart/form-data" action="estimateWrite.do">
            <!-- 제목 입력 -->
            <label class="form-label">제목<span class="star">*</span></label>
            <input type="text" class="form-input" name="title" placeholder="제목을 입력해 주세요." required>
            <!-- 견적요청/문의 입력 -->
            <label class="form-label">견적요청/문의<span class="star">*</span></label>
            <textarea class="form-textarea" name="estimate" placeholder="견적 요청 및 문의 내용을 남겨 주시면 빠르게 피드백 드리겠습니다." required></textarea>
            <!-- 회사/담당자/연락처/이메일/부서/직책 : 3행 2열 -->
            <div class="form-info-row">
                <div class="form-row">
                    <div class="form-col">
                        <label class="form-label">회사명<span class="star">*</span></label>
                        <input type="text" class="form-input" name="company_name" placeholder="회사명을 입력해 주세요." required>
                    </div>
                    <div class="form-col">
                        <label class="form-label">담당자명<span class="star">*</span></label>
                        <input type="text" class="form-input" name="estw_manger" placeholder="담당자명을 입력해 주세요." required>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-col">
                        <label class="form-label">연락처<span class="star">*</span></label>
                        <input type="text" class="form-input" name="estw_tel" placeholder="연락처를 입력해 주세요." required>
                    </div>
                    <div class="form-col">
                        <label class="form-label">이메일<span class="star">*</span></label>
                        <input type="email" class="form-input" name="estw_email" placeholder="이메일을 입력해 주세요." required>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-col">
                        <label class="form-label">부서<span class="star">*</span></label>
                        <input type="text" class="form-input" name="estw_dept" placeholder="부서를 입력해 주세요." required>
                    </div>
                    <div class="form-col">
                        <label class="form-label">직책<span class="star">*</span></label>
                        <input type="text" class="form-input" name="estw_position" placeholder="직책을 입력해 주세요." required>
                    </div>
                </div>
            </div>
            <!-- 첨부파일 (1개까지) -->
            <div class="file-upload-box">
                <input type="file" name="file1">
                <span>선택된 파일 없음</span>
            </div>
            
            <!-- 제출 버튼 -->
            <div class="form-btn-row">
                <button type="submit" class="form-btn">빠른 견적/문의 신청</button>
            </div>
        </form>
    </div>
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
