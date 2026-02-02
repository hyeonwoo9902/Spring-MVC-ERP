document.addEventListener('DOMContentLoaded', () => {
    const formPopup = document.getElementById('formPopup');
    const openFormBtn = document.getElementById('openFormBtn');
    const searchBtn = document.getElementById('searchBtn');
    const cancelBtn = document.getElementById('cancelBtn');
    const deleteBtn = document.getElementById('deleteBtn');
    const qualityForm = document.getElementById('qualityForm');
    const searchInput = document.getElementById('searchInput');
    const recordList = document.getElementById('recordList');

    let savedRecords = [];
    let selectedIndex = null;

    openFormBtn.addEventListener('click', () => {
        qualityForm.reset();
        selectedIndex = null;
        formPopup.style.display = 'flex';
    });

    cancelBtn.addEventListener('click', () => {
        formPopup.style.display = 'none';
        selectedIndex = null;
    });

    qualityForm.addEventListener('submit', (e) => {
        e.preventDefault();
        const data = new FormData(qualityForm);
        const record = {};
        data.forEach((value, key) => record[key] = value);

        if (selectedIndex !== null) {
            if (confirm("수정하시겠습니까?")) {
                savedRecords[selectedIndex] = record;
                updateRecordList();
            }
        } else {
            savedRecords.push(record);
            addRecordToList(record, savedRecords.length - 1);
        }

        formPopup.style.display = 'none';
        selectedIndex = null;
    });

    deleteBtn.addEventListener('click', () => {
        if (selectedIndex !== null && confirm("정말 삭제하시겠습니까?")) {
            savedRecords.splice(selectedIndex, 1);
            updateRecordList();
            formPopup.style.display = 'none';
            selectedIndex = null;
        }
    });

    /*searchBtn.addEventListener('click', () => {
        const keyword = searchInput.value.toLowerCase().trim();
        const index = savedRecords.findIndex(record =>
            record["검사번호"]?.toLowerCase().includes(keyword) ||
            record["품목코드"]?.toLowerCase().includes(keyword) ||
            record["담당자"]?.toLowerCase().includes(keyword)
        );

        if (index !== -1) {
            selectedIndex = index;
            openPopupWithData(savedRecords[index]);
        } else {
            alert("검색 결과가 없습니다.");
        }
    });*/

    function addRecordToList(data, index) {
        const div = document.createElement('div');
        div.className = 'record';

        const keys = ["검사번호", "품목코드", "담당자", "검사유형", "검사결과", "비고"];
        keys.forEach(key => {
            const p = document.createElement('p');
            p.innerHTML = "<strong>${key}:</strong> ${data[key] || ''}";
            div.appendChild(p);
        });

        div.addEventListener('click', () => {
            selectedIndex = index;
            openPopupWithData(savedRecords[index]);
        });

        recordList.appendChild(div);
    }

    function updateRecordList() {
        recordList.innerHTML = '';
        savedRecords.forEach((record, idx) => addRecordToList(record, idx));
    }

    function openPopupWithData(data) {
        qualityForm.reset();
        Object.entries(data).forEach(([key, value]) => {
            if (qualityForm.elements[key]) {
                qualityForm.elements[key].value = value;
            }
        });
        formPopup.style.display = 'flex';
    }
});
