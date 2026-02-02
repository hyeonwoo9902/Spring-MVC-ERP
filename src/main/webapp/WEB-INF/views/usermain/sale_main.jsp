<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="/erp/resources/css/main/sale_main.css" />
<title>HUMIS 영업/관리 페이지</title>
</head>

<script>
	function navigateTo(section) {
		let sectionNames = {
			'btob' : '거래처등록',
			'todo' : '영업일정관리',
			'sp' : '매출실적관리',
			'inventory' : '자재관리',
			'saleorder' : '수주서'
		};

		switch (section) {
			case 'btob':
				window.location.href = '/erp/btob_list.do';
				break;
			case 'todo':
				window.location.href = '/erp/todo_list.do';
				break;
			case 'sp':
				window.location.href = '/erp/sales_list.do';
				break;
			case 'inventory':
				window.location.href = '/erp/inventory_list.do';
				break;
			case 'saleorder':
				window.location.href = '/erp/saleorder_list.do';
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
					<h1 class="title">영업부서</h1>
				</div>

				<div class="cards-grid">

					<div class="card card-planning" onclick="navigateTo('btob')">
						<div class="card-number">1</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/btob.png" alt="거래처 관리" />
						</div>
						<h3 class="card-title">거래처 관리</h3>
						<p class="card-description">
							거래처 정보를 등록하고<br>유형별로 관리할 수 있습니다
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card card-production" onclick="navigateTo('todo')">
						<div class="card-number">2</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/todo.png" alt="영업일정관리" />
						</div>
						<h3 class="card-title">영업일정관리</h3>
						<p class="card-description">
							영업팀의 일정 계획을<br>등록하고 수정할 수 있습니다
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card card-process" onclick="navigateTo('sp')">
						<div class="card-number">3</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/sp.png" alt="매출실적관리" />
						</div>
						<h3 class="card-title">매출실적관리</h3>
						<p class="card-description">
							사용자별 매출 데이터를<br>기간별로 조회하고 분석합니다
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card card-inventory" onclick="navigateTo('inventory')">
						<div class="card-number">4</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/inventory.png" alt="자재관리" />
						</div>
						<h3 class="card-title">자재관리</h3>
						<p class="card-description">
							자재 및 제품의<br>단가 정보를 등록하고 관리합니다
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card card-saleorder" onclick="navigateTo('saleorder')">
						<div class="card-number">5</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/inventory.png" alt="수주서" />
						</div>
						<h3 class="card-title">수주서</h3>
						<p class="card-description">
							제품 주문서를 등록하고<br>출고 및 생산계획과 연동됩니다
						</p>
						<div class="arrow"></div>
					</div>

				</div> 
			</div>
		</div>

	</div>
</body>
</html>
