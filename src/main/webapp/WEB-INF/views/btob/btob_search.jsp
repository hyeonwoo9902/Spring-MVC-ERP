<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    
<!DOCTYPE html>
<html>
   <head>
      <meta charset="UTF-8">
      <title>Insert title here</title>
    
   </head>
   <body>
   
   <table>
      
      <tr>
               <th>거래처ID</th> <!-- 거래처 아이디 -->
               <th>사용자ID</th>
               <th>거래처명</th>
               <th>거래처 담당자</th>
               <th>거래처 종류</th>
               <th>거래처 주소</th>
               <th>거래처 번호</th>
               <th>거래구분</th>
               <th>국내외구분</th>
               <th>영업게시일</th>
               <th>비고</th>
               <th>수정/삭제</th>
               
        </tr>
   
      <c:choose>
        <c:when test="${empty btoblist}">
          <tr>
            <td colspan="12" style="text-align:center;">검색 결과가 없습니다</td>
          </tr>
        </c:when>
        <c:otherwise>
          <c:forEach var="vo" items="${btoblist}">
            
          
           
            
            <tr>
               <td>${vo.business_id}</td> <!-- 거래처 id 시퀀스 -->
              <td>${vo.user_id}</td>
              <td>${vo.business_name}</td>
              <td>${vo.business_user}</td>
              <td>${vo.business_part}</td>
              <td>${vo.business_addr}</td>
              <td>${vo.business_num}</td>
              <td>${vo.business_deal}</td>
              <td>${vo.business_country}</td>
              <td>${vo.business_start}</td>
              <td>${vo.remark}</td>
              <td>
                <button type="button" class="regi" onclick="openEditModal('${vo.business_id}')">수정</button>
                <button type="button" class="del" onclick="deleteBtob('${vo.business_id}')">삭제</button>
              </td>
            </tr>
            
            
          </c:forEach>
        </c:otherwise>
      </c:choose>
   </table>   
      
   </body>
</html>