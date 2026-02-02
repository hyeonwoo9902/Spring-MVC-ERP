<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>로그인</title>
  <style>
    html, body {height:100%;margin:0;padding:0;width:100%;overflow:hidden;}
    .bg-video {
      position: fixed;
      top: 50%;
      left: 50%;
      width: 1920px;    /* 원하는 크기로 조절 */
      height: 1080px;
      transform: translate(-50%, -50%);
      object-fit: cover;
      z-index: -1;
      border-radius: 18px;
      box-shadow: 0 6px 32px rgba(0,0,0,0.13);
    }
    .overlay-container {position:fixed;top:0;left:0;width:100vw;height:100vh;display:flex;justify-content:center;align-items:center;}
    .login-box {width:320px;padding:30px;background:rgba(255,255,255,0.85);border-radius:10px;box-shadow:0 0 10px rgba(0,0,0,0.3);text-align:center;}
    .login-logo {width:200px;}
    input[type="text"],input[type="password"] {width:93%;padding:10px;margin:10px 0;border-radius:5px;border:1px solid #ccc;}
    button {width:100%;padding:12px;background-color:#232323;color:#fff;font-weight:bold;border:none;border-radius:5px;cursor:pointer;}
  </style>
</head>
<body>
  <video autoplay muted loop playsinline class="bg-video">
    <source src="/erp/resources/video/1851190-uhd_3840_2160_25fps (1).mp4" type="video/mp4">
    브라우저가 video 태그를 지원하지 않습니다.
  </video>
  <!-- 중앙 정렬용 wrapper -->
  <div class="overlay-container">
    <div class="login-box">
      <img src="<c:url value='/resources/image/humis.png'/>" alt="로고" class="login-logo" />
      <h2>로그인</h2>
      <c:if test="${not empty error}">
        <div class="error">${error}</div>
      </c:if>
      <form action="/erp/login3.do" method="post">
        <input type="text" name="user_id" placeholder="아이디" required />
        <input type="password" name="password" placeholder="비밀번호" required />
        <button type="submit">로그인</button>
      </form>
    </div>
  </div>
</body>
</html>
