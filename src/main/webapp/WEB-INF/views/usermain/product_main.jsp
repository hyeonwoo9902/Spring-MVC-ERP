<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="/erp/resources/css/main/erp_main.css" />
<title>HUMIS 생산/관리페이지</title>
</head>

<script>
	function navigateTo(section) {
		switch (section) {
		case 'production-planning':
			window.location.href = '/erp/production_plan.do';
			break;
		case 'production':
			window.location.href = '/erp/production_main.do';
			break;	
		case 'inventory':
			window.location.href = '/erp/production/material_status.do';
			break;
		case 'quality-control':
			window.location.href = '/erp/quality_list.do';
			break;
		case 'delivery':
			window.location.href = '/erp/del_list.do';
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
					<h1 class="title">생산계획/공정관리</h1>
				</div>

				<div class="cards-grid">
					<div class="card" onclick="navigateTo('production-planning')">
						<div class="card-number">1</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/production-planning-icon.png" alt="생산계획" />
						</div>
						<h3 class="card-title">생산계획</h3>
						<p class="card-description">
							효율적인 생산 계획 수립과<br>자원 최적화를 위한 솔루션
						</p>
						<div class="arrow"></div>
					</div>
					
					<div class="card" onclick="navigateTo('production')">
						<div class="card-number">2</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/production.png" alt="생산" />
						</div>
						<h3 class="card-title">생산</h3>
						<p class="card-description">
							작업지시 생성·배포로<br>현장 생산을 빠르고 정확하게
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card" onclick="navigateTo('production')">
						<div class="card-number">3</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/inventory.png" alt="자재관리" />
						</div>
						<h3 class="card-title">자재관리</h3>
						<p class="card-description">
							실시간 생산 모니터링과 작업 지시를 통한<br>생산성 향상 및 효율적인 현장 관리
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card" onclick="navigateTo('quality-control')">
						<div class="card-number">4</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/quality-icon.png" alt="품질관리" />
						</div>
						<h3 class="card-title">품질관리</h3>
						<p class="card-description">
							엄격한 품질 검사 및 관리를 통한<br>제품 품질 보장 시스템
						</p>
						<div class="arrow"></div>
					</div>
					
					<div class="card" onclick="navigateTo('delivery')">
						<div class="card-number">5</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/delivery.png" alt="배송관리" />
						</div>
						<h3 class="card-title">배송관리</h3>
						<p class="card-description">
							자재 및 제품의<br>배송 상태와 관리 정보를 제공합니다
						</p>
						<div class="arrow"></div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
