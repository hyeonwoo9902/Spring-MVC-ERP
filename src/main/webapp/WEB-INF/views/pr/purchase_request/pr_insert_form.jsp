<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
	</head>
	<body>
		<input type="text" id="inputValue">
		<button onclick="sendValue()">전달</button>
		
		<script>
		  function sendValue() {
		    const value = document.getElementById("inputValue").value;
		    // 부모창 함수 호출
		    window.opener.setValueFromPopup(value);
		    window.close();
		  }
		</script>
		
	</body>
</html>