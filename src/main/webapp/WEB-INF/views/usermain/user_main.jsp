<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="/erp/resources/css/main/production_main.css" />
<title>HUMIS 조직관리 페이지</title>

</head>

<script>
	function navigateTo(section) {

		let sectionNames = {
			'jogic' : '조직관리',
			'vac' : '휴가신청',
			'phone' : '사내 연락망',
			'emergency' : '사내 비상 연락망'
		};

		// 실제 페이지 이동 로직
		switch (section) {
		case 'jogic':
			window.location.href = '/erp/jogic.do';
			break;
		case 'vac':
			window.location.href = '/erp/vac_list.do';
			break;
		case 'phone':
			window.location.href = '/erp/useremp_list.do';
			break;
		case 'emergency':
			window.location.href = '/erp/emc_list.do';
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
					<h1 class="title">인사부서</h1>
				</div>

				<div class="cards-grid">
					<div class="card card-planning"
						onclick="navigateTo('jogic')">
						<div class="card-number">1</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/jogic.png"
								alt="조직관리" />
						</div>
						<h3 class="card-title">조직관리</h3>
						<p class="card-description">
							사원정보,부서구성,직급체계 등<br>조직 구조를 효율적으로 관리하는 인사 핵심 기능
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card card-production"
						onclick="navigateTo('vac')">
						<div class="card-number">2</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/vac.png" alt="휴가신청" />
						</div>
						<h3 class="card-title">휴가신청</h3>
						<p class="card-description">
							연차, 병가 등 다양한 휴가 신청 및<br>승인 절차를 시스템으로 간편하게 처리
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card card-process"
						onclick="navigateTo('phone')">
						<div class="card-number">3</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/phone.png" alt="공정관리" />
						</div>
						<h3 class="card-title">사내연락망</h3>
						<p class="card-description">
							부서별/직급별 연락처를 통합하여<br>빠르고 정확한 커뮤니케이션 지원
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card card-quality"
						onclick="navigateTo('emergency')">
						<div class="card-number">4</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/emergency.png" alt="사내비상연락망" />
						</div>
						<h3 class="card-title">사내비상연락망</h3>
						<p class="card-description">
							위기 상황 시 신속 대응을 위한<br>중요 인력 비상 연락 체계 구축
						</p>
						<div class="arrow"></div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>