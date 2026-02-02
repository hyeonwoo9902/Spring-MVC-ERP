<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
		<link rel="stylesheet" href="/erp/resources/css/reset.css" />
		<link rel="stylesheet" href="/erp/resources/css/index.css" /> 
		
		<style>
			.content-bg-video {
				position: absolute;
				top: 0; left: 0; width: 100%; height: 100%;
				object-fit: cover;
				z-index: 0;
			}
			.content {
				position: relative;
				overflow: hidden;
				flex: 1;
				display: flex;
				flex-direction: column;
				align-items: center;
				justify-content: center;
				height: 100vh;
			}
			.content .hero, .content .features {
				position: relative;
				z-index: 1;
			}
			/* 하얀 투명오버레이 효과(선택) */
			.content::after {
				content: "";
				position: absolute;
				top: 0; left: 0; width: 100%; height: 100%;
				/* background: rgba(255,255,255,0.5); /* 투명도 조절 */ 
 */				z-index: 1;
				pointer-events: none;
			}
			
		</style>
	</head>
	<body>
	<div class="main">
		<div class="sidebar"><jsp:include page="../sidebar/sidebar.jsp"/></div>
	
		<div class="content">
			<!-- 배경 동영상 -->
			<video class="content-bg-video" autoplay muted loop playsinline>
				<source src="/erp/resources/video/city2.mp4" type="video/mp4">
				Your browser does not support the video tag.
			</video>
		
	        <section class="hero">
	            <h1>HUMIS ERP로<br>스마트한 업무 시작!</h1>
	            
	        </section>
	        <section class="features">
	        </section>
		</div>
	</div>	
	</body>
</html>
