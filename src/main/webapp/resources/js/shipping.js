const savedData = [];

function handleSave(e) {
  e.preventDefault();
  const form = document.getElementById('shoppingForm');
  const data = Object.fromEntries(new FormData(form).entries());
  savedData.push(data);
  alert("저장되었습니다.");
  form.reset();
}

function searchData() {
  const keyword = document.getElementById('searchInput').value.trim();
  const matched = savedData.filter(item => item.requestor && item.requestor.includes(keyword));

  const popup = window.open('', 'popup', 'width=800,height=600,scrollbars=yes');
  popup.document.write(`<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>검색 결과</title>
  <style>
    body { font-family: 'Segoe UI', sans-serif; padding: 30px; background: #f9f9f9; }
    h2 { color: #3F91D5; margin-bottom: 20px; }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th, td { border: 1px solid #ccc; padding: 10px; text-align: center; }
    th { background-color: #f0f0f0; }
  </style>
</head>
<body>
  <h2>검색된 쇼핑 요청 목록</h2>
  ${
    matched.length === 0 ? '<p>검색 결과가 없습니다.</p>' :
    `<table>
      <thead>
        <tr>
          <th>요청자</th>
          <th>품목명</th>
          <th>수량</th>
          <th>단가</th>
          <th>예상 납기</th>
          <th>비고</th>
        </tr>
      </thead>
      <tbody>
        ${matched.map(item => `
          <tr>
            <td>${item.requestor}</td>
            <td>${item.itemName}</td>
            <td>${item.qty}</td>
            <td>${item.price}</td>
            <td>${item.expectedDate}</td>
            <td>${item.note}</td>
          </tr>
        `).join('')}
      </tbody>
    </table>`
  }
</body>
</html>`);
  popup.document.close();
}
