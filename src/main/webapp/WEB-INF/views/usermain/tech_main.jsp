<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="/erp/resources/css/main/erp_main.css" />
<title>HUMIS 기술/관리페이지</title>
</head>

<script>
	function navigateTo(section) {
		let sectionNames = {
			'rma': 'rma관리',
			'rd': 'r&d',
			'qa': 'qa',
			'vis': '기술지원',
			'view': '견적'
		};

		switch (section) {
			case 'rma':
				window.location.href = '/erp/rma_list.do';
				break;
			case 'rd':
				window.location.href = '/erp/rd_list.do';
				break;
			case 'qa':
				window.location.href = '/erp/qa_list.do';
				break;
			case 'vis':
				window.location.href = '/erp/vis_list.do';
				break;
			case 'view':
				window.location.href = '/erp/estimatewriter/view.do';
				break;
		}
	}
</script>

<body>
	<div class="main">
		<div class="sidebar">
			<%@ include file="/WEB-INF/views/sidebar/sidebar.jsp"%>
		</div>

		<div class="content">
			<div class="container">
				<div class="header">
					<h1 class="title">기술부서</h1>
				</div>

				<div class="cards-grid">

					<!-- 카드 1: RMA관리 -->
					<div class="card card-planning" onclick="navigateTo('rma')">
						<div class="card-number">1</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/rma.png" alt="RMA관리" />
						</div>
						<h3 class="card-title">RMA관리</h3>
						<p class="card-description">
							고객 반품, 불량 대응을 위한<br>
							RMA 요청 등록 및 처리 관리
						</p>
						<div class="arrow"></div>
					</div>

					<!-- 카드 2: R&D -->
					<div class="card card-production" onclick="navigateTo('rd')">
						<div class="card-number">2</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/r&d.png" alt="R&D" />
						</div>
						<h3 class="card-title">R&D</h3>
						<p class="card-description">
							제품 개발과 실험 진행을 위한<br>
							연구 과제 및 진행율 관리
						</p>
						<div class="arrow"></div>
					</div>

					<!-- 카드 3: QA -->
					<div class="card card-process" onclick="navigateTo('qa')">
						<div class="card-number">3</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/qa.png" alt="QA" />
						</div>
						<h3 class="card-title">QA</h3>
						<p class="card-description">
							생산 품질 테스트 결과 관리와<br>
							불량률 통계 분석 지원
						</p>
						<div class="arrow"></div>
					</div>

					<!-- 카드 4: 기술지원 -->
					<div class="card card-quality" onclick="navigateTo('vis')">
						<div class="card-number">4</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/tech.png" alt="기술지원" />
						</div>
						<h3 class="card-title">기술지원</h3>
						<p class="card-description">
							고객 기술 문의 응대 및<br>
							설치·AS 처리 이력 통합 관리
						</p>
						<div class="arrow"></div>
					</div>

					<!-- 카드 5: 견적 -->
					<div class="card card-estimate" onclick="navigateTo('view')">
						<div class="card-number">5</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/poregi.png" alt="견적" />
						</div>
						<h3 class="card-title">견적</h3>
						<p class="card-description">
							제품/서비스 단가 기반<br>
							거래처 맞춤형 견적서 작성 및 조회
						</p>
						<div class="arrow"></div>
					</div>

				</div>
			</div>
		</div>
	</div>
</body>
</html>
