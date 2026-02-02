<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="/erp/resources/css/main/pr_sell_main.css" />
<title>HUMIS 구매/관리페이지</title>



</head>



<script>
	function navigateTo(section) {

		let sectionNames = {
			'pr' : 'pr생성/등록',
			'po' : 'po등록',
			'polist' : 'po 목록조회',
			'sell' : '구매단가',
			'model':'품목등록',
			'acc':'악세사리등록'
		};

		// 실제 페이지 이동 로직
		switch (section) {
		case 'pr':
			window.location.href = '/erp/pr_list.do';
			break;
		case 'po':
			window.location.href = '/erp/list_for_po.do';
			break;
		case 'polist':
			window.location.href = '/erp/po_list.do';
			break;
		case 'sell':
			window.location.href = '/erp/pr_cost.do';
			break;
		case 'model':
			window.location.href = '/erp/register_new_item.do';
			break;
		case 'acc':
			window.location.href = '/erp/register_new_acc.do';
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
					<h1 class="title">구매부서</h1>
				</div>

				<div class="cards-grid">
					<div class="card card-planning"
						onclick="navigateTo('pr')">
						<div class="card-number">1</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/pr.png"
								alt="pr생성/등록" />
						</div>
						<h3 class="card-title">pr생성/등록</h3>
						<p class="card-description">
							사내 각 부서의 구매 요청(PR)을<br>작성하고 효율적으로 통합 관리
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card card-production"
						onclick="navigateTo('po')">
						<div class="card-number">2</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/poregi.png" alt="po등록" />
						</div>
						<h3 class="card-title">po등록</h3>
						<p class="card-description">
							승인된 PR을 바탕으로<br>공급업체에 발주서를 생성 및 전달
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card card-process"
						onclick="navigateTo('polist')">
						<div class="card-number">3</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/list.png" alt="공정관리" />
						</div>
						<h3 class="card-title">po목록</h3>
						<p class="card-description">
							등록된 발주 내역을 조회하고<br>진행 상태를 실시간 확인
						</p>
						<div class="arrow"></div>
					</div>

					<div class="card card-quality"
						onclick="navigateTo('sell')">
						<div class="card-number">4</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/sell.png" alt="구매단가" />
						</div>
						<h3 class="card-title">구매단가</h3>
						<p class="card-description">
							모델 및 자재의 구매단가를<br>등록하고 이력을 효율적으로 관리
						</p>
						<div class="arrow"></div>
					</div>
					
					
					<div class="card card-quality"
						onclick="navigateTo('model')">
						<div class="card-number">5</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/model.png" alt="구매단가" />
						</div>
						<h3 class="card-title">품목등록</h3>
						<p class="card-description">
								신규 모델 및 자재 정보를<br>등록하고 체계적으로 관리
						</p>
						<div class="arrow"></div>
					</div>
					
					<div class="card card-quality"
						onclick="navigateTo('acc')">
						<div class="card-number">6</div>
						<div class="card-icon">
							<img src="/erp/resources/image/main/acc.png" alt="구매단가" />
						</div>
						<h3 class="card-title">악세사리 등록</h3>
						<p class="card-description">
							악세사리 사양과 재고 정보를<br>등록·갱신하여 효율적으로 운영
						</p>
						<div class="arrow"></div>
					</div>
				</div>
			</div>
		</div>
	</div>
	
</body>
</html>