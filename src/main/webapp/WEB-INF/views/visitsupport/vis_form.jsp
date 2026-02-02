<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>방문지원신청서 입력</title>
      <link rel="stylesheet" href="<c:url value='/resources/css/index.css'/>">
    <style>
       
        form {
            max-width: 900px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border: 1px solid #ddd;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        h2 {
            margin-bottom: 20px;
            font-size: 20px;
            color: #3f91d5;
        }

        label {
            font-weight: 600;
            display: block;
            margin-bottom: 6px;
        }

        .req {
            color: red;
            margin-left: 4px;
        }

        input[type="text"],
        textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }

        textarea {
            min-height: 100px;
            resize: vertical;
        }

        .grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-section {
            margin-bottom: 25px;
        }

        button[type="submit"] {
            background-color: #3f91d5;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 4px;
            font-size: 15px;
            cursor: pointer;
        }

        button[type="submit"]:hover {
            background-color: #2e6ca5;
        } 
    </style>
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

<form action="${pageContext.request.contextPath}/vis_form.do" method="post">
    <h2>방문지원신청서 작성</h2>

    <div class="form-section grid-2">
        <div>
            <label>회사명 <span class="req">*</span></label>
            <input type="text" name="company_name" required />
        </div>
        <div>
            <label>부서명 <span class="req">*</span></label>
            <input type="text" name="dept_name" required />
        </div>

        <div>
            <label>담당자명 <span class="req">*</span></label>
            <input type="text" name="manager_name" required />
        </div>
        <div>
            <label>연락처 <span class="req">*</span></label>
            <input type="text" name="manager_phone" required />
        </div>

        <div class="grid-2 full">
            <label>회사주소 <span class="req">*</span></label>
            <input type="text" name="company_addr" required />
        </div>
    </div>

    <div class="form-section">
        <label>비고</label>
        <textarea name="remark" placeholder="요청 사항이나 참고사항이 있다면 입력하세요."></textarea>
    </div>

    <div class="form-section">
        <button type="submit">등록</button>
    </div>
</form>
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
