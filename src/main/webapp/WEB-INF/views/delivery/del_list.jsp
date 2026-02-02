<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:if test="${ empty sessionScope.loginUser }">
    <script>
        alert("로그인 후 이용해주세요");
        location.href="${pageContext.request.contextPath}/login.do";
    </script>
</c:if>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>배송 전체 조회</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    <link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
     <link rel="stylesheet" href="/erp/resources/css/production/del_list.css" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

</head>
<body>
<div class="main">
    <div class="sidebar">
        <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
    </div>
    <div class="content">
        <div class="page-titlebar">
            <h2>배송 전체 조회</h2>
            <div class="btn-group">
                <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#insertModal">
                배송 등록
                </button>
                <button type="button" class="btn btn-danger" onclick="deleteChecked()">
                삭제
                </button>
                <button type="button" class="btn btn-secondary" onclick="location.href='${pageContext.request.contextPath}/saleorder_list.do'">
                수주서 전체조회
                </button>
            </div>
        </div>

        <form id="deleteForm" action="${pageContext.request.contextPath}/del_delete.do" method="post">
            <input type="hidden" name="ids" id="deleteIds">
        </form>

		<script>
            // 전체 선택/해제
            function toggleAll(all){
                let checkboxes = document.querySelectorAll("input[name='delivery_id']");
                checkboxes.forEach(chk => chk.checked = all.checked);
            }
            // 삭제
            function deleteChecked() {
                let checked = Array.from(document.querySelectorAll("input[name='delivery_id']:checked"));
                if (checked.length === 0) {
                    alert("삭제할 항목을 선택하세요.");
                    return;
                }
                if (!confirm("정말 삭제하시겠습니까?")) return;
                let ids = checked.map(chk => chk.value).join(",");
                document.getElementById("deleteIds").value = ids;
                document.getElementById("deleteForm").submit();
            }

            // 등록 모달 오픈시 초기화
            function openInsertModal(){
                document.getElementById("modalTitle").innerText = "배송 등록";
                document.getElementById("modalForm").reset();
                document.getElementById("modalForm").action = "${pageContext.request.contextPath}/del_insert.do";
                document.getElementById("modal_delivery_id").value = "";
                document.getElementById("modal_tracking_number").value = "";
            }

            // 수정 버튼 클릭 시
            function openUpdateModal(){
                let checked = Array.from(document.querySelectorAll("input[name='delivery_id']:checked"));
                if (checked.length !== 1) {
                    alert("수정할 항목을 하나만 선택하세요.");
                    return;
                }
                // 테이블에서 데이터 추출
                let tr = checked[0].closest("tr");
                let tds = tr.getElementsByTagName("td");
                // 모달에 값 세팅
                document.getElementById("modalTitle").innerText = "배송 수정";
                document.getElementById("modalForm").action = "${pageContext.request.contextPath}/del_update.do";
                document.getElementById("modal_delivery_id").value = tds[1].innerText.trim();
                document.getElementById("modal_tracking_number").value = tds[2].innerText.trim();
                document.getElementById("modal_order_id").value = tds[3].innerText.trim();
                document.getElementById("modal_delivery_status").value = tds[4].innerText.trim();
                document.getElementById("modal_shipment_type").value = tds[5].innerText.trim();
                document.getElementById("modal_delivery_date").value = tds[6].innerText.trim();
                // 모달 띄우기
                var myModal = new bootstrap.Modal(document.getElementById('insertModal'));
                myModal.show();
            }
        </script>

        <div class="table-wrap">
            <form id="deliveryListForm">
                <table>
                    <thead>
                        <tr>
                            <th><input type="checkbox" id="checkAll" onclick="toggleAll(this)"></th>
                            <th>DELIVERY_ID</th>
                            <th>TRACKING_NUMBER</th>
                            <th>ORDER_ID</th>
                            <th>DELIVERY_STATUS</th>
                            <th>SHIPMENT_TYPE</th>
                            <th>DELIVERY_DATE</th>
                            <th>REG_DATE</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="vo" items="${list}">
                            <tr class="row-clickable" onclick="if(event.target.type!=='checkbox'){goDetail('${vo.delivery_id}')}">
                                <td><input type="checkbox" name="delivery_id" value="${vo.delivery_id}" onclick="event.stopPropagation()"></td>
                                <td>${vo.delivery_id}</td>
                                <td>${vo.tracking_number}</td>
                                <td>${vo.order_id}</td>
                                <td>${vo.delivery_status}</td>
                                <td>${vo.shipment_type}</td>
                                <td><c:if test="${not empty vo.delivery_date}"><fmt:formatDate value="${vo.delivery_date}" pattern="yyyy-MM-dd" /></c:if></td>
                                <td><c:if test="${not empty vo.reg_date}"><fmt:formatDate value="${vo.reg_date}" pattern="yyyy-MM-dd" /></c:if></td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty list}">
                            <tr><td colspan="8">조회된 데이터가 없습니다.</td></tr>
                        </c:if>
                    </tbody>
                </table>
            </form>
        </div>

        <!-- 배송등록 모달 -->
        <div class="modal fade" id="insertModal" tabindex="-1" aria-labelledby="insertModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <form action="${pageContext.request.contextPath}/del_insert.do" method="post">
                        <div class="modal-header">
                            <h5 class="modal-title" id="insertModalLabel">배송 등록</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
                        </div>
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label">주문번호</label>
                                <select name="order_id" class="form-select" required>
                                    <option value="">선택</option>
                                    <c:forEach var="oid" items="${orderIdList}">
                                        <option value="${oid.order_id}">${oid.order_id}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">배송진행상태</label>
                                <select name="delivery_status" class="form-select" required>
                                    <option value="">선택</option>
                                    <option value="준비중">준비중</option>
                                    <option value="배송중">배송중</option>
                                    <option value="배송완료">배송완료</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">배송구분</label>
                                <select name="shipment_type" class="form-select" required>
                                    <option value="">선택</option>
                                    <option value="입고">입고</option>
                                    <option value="중개출고">중개출고</option>
                                    <option value="생산출고">생산출고</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">배송날짜</label>
                                <input type="date" name="delivery_date" class="form-control" required>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">취소</button>
                            <button type="submit" class="btn btn-primary">등록</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

    </div>
</div>
<script>
    function toggleAll(all){
        let checkboxes = document.querySelectorAll("input[name='delivery_id']");
        checkboxes.forEach(chk => chk.checked = all.checked);
    }
    function deleteChecked() {
        let checked = Array.from(document.querySelectorAll("input[name='delivery_id']:checked"));
        if (checked.length === 0) {
            alert("삭제할 항목을 선택하세요.");
            return;
        }
        if (!confirm("정말 삭제하시겠습니까?")) return;
        let ids = checked.map(chk => chk.value).join(",");
        document.getElementById("deleteIds").value = ids;
        document.getElementById("deleteForm").submit();
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
