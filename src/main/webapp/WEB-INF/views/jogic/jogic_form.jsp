<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${ empty sessionScope.loginUser }">
  <script>
    alert("로그인 후 이용하세요");
    location.href="${pageContext.request.contextPath}/login.do";
  </script>
</c:if>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>구성원 등록/수정</title>
  <link rel="stylesheet" href="/erp/resources/css/reset.css" />
  <link rel="stylesheet" href="/erp/resources/css/jogicform.css" />

  <script>
        
  function generateValues() {
     fetch("${pageContext.request.contextPath}/getAutoValues.do")
       .then(res => res.text())
       .then(txt => {
         const parts = txt.split(",");
         const emp = parts[0].split(":")[1];
         const uid = parts[1].split(":")[1];
         document.getElementById("emp_num").value = emp;
         document.getElementById("user_id").value = uid;
       })
       .catch(e => {
         alert("자동 생성 중 오류 발생: " + e.message);
         console.error(e);
       });
   }
     //user_id중복체크
     function generateUserId() {
       fetch("${pageContext.request.contextPath}/getNextUserId.do")
       .then(res => res.text())
       .then(txt => {
           document.getElementById("user_id").value = txt.trim();
       })
       .catch(e => {
           alert("자동생성 오류: " + e.message);
       });
   }


   // 1. 핸드폰 중복확인 (FormData + POST)
      function checkPhone(form) {
    const phone_number = form.phone_number.value.trim();
    if (!phone_number) {
        alert('개인번호를 입력하세요.');
        form.phone_number.focus();
        return;
    }
    const params = new URLSearchParams();
    params.append("phone_number", phone_number);
    fetch('${pageContext.request.contextPath}/checkPhone.do', {
        method: 'POST',
        body: params,
        headers: {'Content-Type': 'application/x-www-form-urlencoded'}
    })
    .then(res => res.text())
    .then(text => {
        alert(text);
    })
    .catch(err => {
        alert('중복확인 중 오류 발생');
        console.error(err);
    });
}

   // 2. 이메일 중복확인 (FormData + POST)
   function checkEmail(form) {
    const email = form.email.value.trim();
    if (!email) {
        alert('이메일을 입력하세요.');
        form.email.focus();
        return;
    }
    const params = new URLSearchParams();
    params.append("email", email);

    fetch('${pageContext.request.contextPath}/checkEmail.do', {
        method: 'POST',
        body: params,
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
    })
    .then(res => res.text())
    .then(text => {
        if (text.includes('이미 사용 중')) {
            alert('중복된 이메일입니다.');
            form.email.focus();
            return; // 여기서 종료
        }
        // 중복 아님 → 등록
       form.submit(); 
    })
    .catch(err => {
        alert('중복확인 중 오류 발생');
        console.error(err);
    });
}



   // 3. 등록 버튼 클릭 시 중복 검사 후 submit (FormData + POST)
      function m_send(form) {
          const phone_number = form.phone_number.value.trim();
          const email = form.email.value.trim();
      
          if (!phone_number) {
              alert('개인번호(핸드폰 번호)를 입력하세요.');
              form.phone_number.focus();
              return;
          }
          if (!email) {
              alert('이메일을 입력하세요.');
              form.email.focus();
              return;
          }
      
          // 두 fetch를 동시에 실행 (Promise.all)
          const phoneForm = new FormData();
          phoneForm.append("phone_number", phone_number);
      
          const emailForm = new FormData();
          emailForm.append("email", email);
      
          Promise.all([
              fetch('${pageContext.request.contextPath}/checkPhone.do', {
                  method: 'POST',
                  body: phoneForm
              }).then(res => res.text()),
              fetch('${pageContext.request.contextPath}/checkEmail.do', {
                  method: 'POST',
                  body: emailForm
              }).then(res => res.text())
          ]).then(([phoneText, emailText]) => {
              if (phoneText.includes('이미 사용 중')) {
                  alert('중복된 번호입니다.');
                  form.phone_number.focus();
                  return;
              }
              if (emailText.includes('이미 사용 중')) {
                  alert('중복된 이메일입니다.');
                  form.email.focus();
                  return;
              }
              // 중복 없음
              form.submit();
          }).catch(e => {
              alert('중복확인 중 오류 발생');
              console.error(e);
          });
      }
  </script>
</head>

<body>
   <div id="main_page">
        <h2>${vo == null ? "구성원 등록" : "구성원 수정"}</h2>
           <form method="post" action="${vo == null ? 'jogic_insert.do' : 'jogic_update.do'}">
         
             <p>
               사번: 
               <input type="text" name="emp_num" id="emp_num" value="${vo.emp_num}" ${vo != null ? "readonly" : ""} readonly>
               <button type="button" onclick="generateValues()">자동생성</button>
             </p>
         
             <p>
              사용자 ID: 
              <input type="text" name="user_id" id="user_id" value="${vo.user_id}" ${vo != null ? "readonly" : ""} readonly required>
            </p>

         
             <p>이름: <input type="text" name="user_name" value="${vo.user_name}"></p>
             <p>PWD: <input type="password" name="password" value="${vo.password}"></p>
             <p>
               부서: 
                 <select name="department_id" required>
                   <option value="">부서선택</option>
                   <option value="10" ${vo.department_id == 10 ? 'selected' : ''}>10 - 인사부서</option>
                   <option value="20" ${vo.department_id == 20 ? 'selected' : ''}>20 - 생산부서</option>
                   <option value="30" ${vo.department_id == 30 ? 'selected' : ''}>30 - 구매부서</option>
                   <option value="40" ${vo.department_id == 40 ? 'selected' : ''}>40 - 기술부서</option>
                   <option value="50" ${vo.department_id == 50 ? 'selected' : ''}>50 - 영업부서</option>
                 </select>
            </p>

             <p>직급: <input type="text" name="position" value="${vo.position}"></p>
             <p>전화번호: <input type="text" name="tel" value="${vo.tel}"></p>
         
             <p>
               개인번호: 
               <input type="text" name="phone_number" id="phone_number" value="${vo.phone_number}">
               <button type="button" onclick="checkPhone(this.form)">중복확인</button>
             </p>
         
             <p>직책: <input type="text" name="job" value="${vo.job}"></p>
             <p>호봉: <input type="text" name="pay_step" value="${vo.pay_step}"></p>
         
             <p>
               이메일: 
               <input type="email" name="email" id="email" value="${vo.email}">
               <button type="button" onclick="checkEmail(this.form)">중복확인</button>
             </p>
            
            <td colspan="2" align="center">
                 <input type="submit" class="wide" value="등록">
                 <input type="button" class="wide" value="취소" onclick="location.href='jogic.do'">
            </td>

           
           </form>
   </div>
</body>
</html>

























