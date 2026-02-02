 const scheduleData = {}; // 날짜별 일정 저장
        let currentMonth = new Date().getMonth();
        let currentYear = new Date().getFullYear();
        let selectedDate = '';

        function createCalendar(month, year) {
            const monthYear = document.getElementById("monthYear");
            const calendar = document.getElementById("calendar");
            const monthNames = ["1월", "2월", "3월", "4월", "5월", "6월",
                                "7월", "8월", "9월", "10월", "11월", "12월"];

            calendar.innerHTML = '';
            monthYear.textContent = `${year}년 ${monthNames[month]}`;

            const firstDay = new Date(year, month, 1).getDay();
            const daysInMonth = new Date(year, month + 1, 0).getDate();
            const today = new Date();
            today.setHours(0, 0, 0, 0); // 오늘 기준

            for (let i = 0; i < firstDay; i++) {
                calendar.innerHTML += `<div></div>`;
            }

            for (let day = 1; day <= daysInMonth; day++) {
                const dateKey = `${year}-${month + 1}-${day}`;
                const dateObj = new Date(year, month, day);
                const dayDiv = document.createElement("div");
                dayDiv.innerHTML = `<strong>${day}</strong>`;

                // 해당 날짜에 여러 일정이 있으면 표시
                if (scheduleData[dateKey]) {
                    scheduleData[dateKey].forEach((schedule, index) => {
                        dayDiv.innerHTML += `
                            <div class="schedule">
                                ${schedule}
                                <span class="delete-btn" onclick="deleteSchedule('${dateKey}', ${index})">삭제</span>
                            </div>
                        `;
                    });
                }

                if (dateObj < today) {
                    dayDiv.classList.add("inactive"); // 비활성화
                } else {
                    dayDiv.classList.add("active");
                    dayDiv.onclick = () => openInput(dateKey);
                }

                calendar.appendChild(dayDiv);
            }
        }
				//추가한 부분
			createCalendar(currentMonth, currentYear);
			updateScheduleListForMonth(currentMonth, currentYear);
			
        function changeMonth(offset) {
            currentMonth += offset;
	            if (currentMonth < 0) {
	                currentMonth = 11;
	                currentYear--;
	            } else if (currentMonth > 11) {
	                currentMonth = 0;
	                currentYear++;
	            }
	            createCalendar(currentMonth, currentYear);
	            document.getElementById("inputArea").style.display = "none";
	        }

        function openInput(dateKey) {
            selectedDate = dateKey;
            document.getElementById("inputArea").style.display = "block";
            document.getElementById("selectedDateText").textContent = `선택한 날짜: ${dateKey}`;

            // 기존 일정들 표시 (여러 일정을 입력할 수 있도록)
            document.getElementById("scheduleInput").value = scheduleData[dateKey] ? scheduleData[dateKey].join('\n') : '';
        }

        function saveSchedule() {
		    const value = document.getElementById("scheduleInput").value.trim();
		    if (value) {
		        const newSchedules = value
		            .split('\n')                         // 줄바꿈으로 나누고
		            .map(item => item.trim())           // 양끝 공백 제거
		            .filter(item => item.length > 0);   // 빈 줄 제거
		
		        if (!scheduleData[selectedDate]) {
		            scheduleData[selectedDate] = [];
		        }
		
		        scheduleData[selectedDate].push(...newSchedules); // 기존에 추가
		    }
		
		    createCalendar(currentMonth, currentYear); // 달력 새로 그림
		    updateScheduleList(selectedDate);          // 오른쪽 리스트도 업데이트
		    document.getElementById("inputArea").style.display = "none"; // 입력창 닫기
		
		
		updateScheduleListForMonth(currentMonth, currentYear);//추가한거
		
		}


        function deleteSchedule(dateKey, index) {
            scheduleData[dateKey].splice(index, 1); // 해당 일정 삭제
            if (scheduleData[dateKey].length === 0) {
                delete scheduleData[dateKey]; // 일정이 없으면 날짜 삭제
            }
            createCalendar(currentMonth, currentYear); // 달력 갱신
        
        	updateScheduleListForMonth(currentMonth, currentYear);
        }
        //여기부터 추가했음
        function openInput(dateKey) {
		    selectedDate = dateKey;
		    document.getElementById("inputArea").style.display = "block";
		    document.getElementById("selectedDateText").textContent = `선택한 날짜: ${dateKey}`;
		    document.getElementById("scheduleInput").value = scheduleData[dateKey] ? scheduleData[dateKey].join('\n') : '';
		    
		    updateScheduleList(dateKey);  // 리스트 업데이트 호출
		}

        function updateScheduleList(dateKey) {
		    const listContainer = document.getElementById("scheduleItems");
		    listContainer.innerHTML = `<h3>${dateKey} 일정</h3>`;
		
		    if (scheduleData[dateKey] && scheduleData[dateKey].length > 0) {
		        scheduleData[dateKey].forEach((item, idx) => {
		            const listItem = document.createElement("div");
		            listItem.className = "schedule-item";
		            listItem.textContent = `• ${item}`;
		            listContainer.appendChild(listItem);
		        });
		    } else {
		        listContainer.innerHTML += `<p>일정이 없습니다.</p>`;
		    }
		}

		//추가한거
		function updateScheduleListForMonth(month, year) {
		  const listDiv = document.getElementById("scheduleItems");
		  listDiv.innerHTML = "";
		
		  const currentMonthKey = month + 1;
		
			  for (let key in scheduleData) {
			    const [y, m, d] = key.split('-').map(Number);
			    if (y === year && m === currentMonthKey) {
			      scheduleData[key].forEach((item) => {
			        const div = document.createElement("div");
			        div.className = "schedule-item";
			        div.textContent = `${key}: ${item}`;
			        listDiv.appendChild(div);
			      });
			    }
			  }
			}


        // 초기 달력 생성
        createCalendar(currentMonth, currentYear);