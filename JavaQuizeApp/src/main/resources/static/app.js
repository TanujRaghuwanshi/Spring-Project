// Helper function to show notifications
function showAlert(message, type) {
    const alertBox = document.getElementById('alert');
    if(alertBox) {
        alertBox.textContent = message;
        alertBox.className = `alert ${type}`;
        alertBox.style.display = 'block';
        setTimeout(() => {
            alertBox.style.display = 'none';
        }, 3000);
    } else {
        alert(message);
    }
}

// Fetch all questions
async function fetchAllQuestions() {
    try {
        const response = await fetch('/question/allquestions');
        if (!response.ok) throw new Error("Failed to fetch questions");
        const questions = await response.json();
        console.log(questions);
         
        const container = document.getElementById('questionsList');
        if(container) {
            container.innerHTML = '';
            if (questions.length === 0) {
                container.innerHTML = '<p>No questions found.</p>';
            }
            questions.forEach(q => {
                const title = q.question_title || q.questionTitle || "No Title";
                const diff = q.difficulty_level || q.difficultyLevel || "Normal";
                const rightAns = q.right_answer || q.rightAnswer || "N/A";
                
                const card = document.createElement('div');
                card.className = 'item-card';
                card.innerHTML = `
                    <div class="item-title">${title} <span class="badges">${q.category}</span><span class="badges" style="background:#10b981">${diff}</span></div>
                    <div class="options-grid" style="pointer-events: none;">
                        <div class="option-label">A) ${q.option1}</div>
                        <div class="option-label">B) ${q.option2}</div>
                        <div class="option-label">C) ${q.option3}</div>
                        <div class="option-label">D) ${q.option4}</div>
                    </div>
                    <p style="margin-top: 10px; font-weight: 600; color: #10b981;">Right Answer: ${rightAns}</p>
                `;
                container.appendChild(card);
            });
        }
    } catch (error) {
        console.error(error);
        showAlert("Failed to load questions", "error");
    }
}

// Add a new question
async function submitQuestionForm(event) {
    event.preventDefault();
    const formData = new FormData(event.target);
    const data = Object.fromEntries(formData.entries());
    
    try {
        const response = await fetch('/question/add', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(data)
        });
        
        if(response.ok) {
            const respText = await response.text();
            showAlert(respText || "Question added successfully!", "success");
            event.target.reset();
        } else {
            throw new Error("Failed");
        }
    } catch(err) {
        console.error(err);
        showAlert("Failed to add question", "error");
    }
}

// Create a new quiz
async function createQuiz(event) {
    event.preventDefault();
    const formData = new FormData(event.target);
    const title = formData.get('title');
    const category = formData.get('category');
    const numQ = formData.get('numQ');

    try {
        const response = await fetch(`/quiz/create?category=${category}&numQ=${numQ}&title=${title}`, {
            method: 'POST'
        });

        if(response.ok) {
            const textResponse = await response.text();
            showAlert(textResponse || "Quiz created successfully!", "success");
            event.target.reset();
        } else {
            throw new Error("Failed to create quiz");
        }
    } catch(error) {
        console.error(error);
        showAlert("Error creating quiz", "error");
    }
}

// Global variable for taking quiz
let currentQuizId = null;

// Load a quiz to take
async function loadQuizToTake(event) {
    event.preventDefault();
    const quizId = document.getElementById('quizIdInput').value;
    if(!quizId) return;

    try {
        const response = await fetch(`/quiz/get/${quizId}`);
        if(response.ok) {
            const questions = await response.json();
            currentQuizId = quizId;
            renderQuizQuestions(questions);
            document.getElementById('quizFormSection').style.display = 'block';
        } else {
            throw new Error("Quiz not found");
        }
    } catch(error) {
        console.error(error);
        showAlert("Failed to load quiz. Verify the ID.", "error");
    }
}

// Render the questions for taking a quiz
function renderQuizQuestions(questions) {
    const container = document.getElementById('takeQuizQuestionsList');
    container.innerHTML = '';
    
    if(questions.length === 0) {
        container.innerHTML = '<p>No questions found in this quiz.</p>';
        return;
    }

    questions.forEach((q, index) => {
        const div = document.createElement('div');
        div.className = 'item-card';
        div.innerHTML = `
            <div class="item-title">Q${index + 1}: ${q.question_title}</div>
            <div class="options-grid">
                <label class="option-label">
                    <input type="radio" name="q_${q.id}" value="${q.option1}" required> 
                    ${q.option1}
                </label>
                <label class="option-label">
                    <input type="radio" name="q_${q.id}" value="${q.option2}" required> 
                    ${q.option2}
                </label>
                <label class="option-label">
                    <input type="radio" name="q_${q.id}" value="${q.option3}" required> 
                    ${q.option3}
                </label>
                <label class="option-label">
                    <input type="radio" name="q_${q.id}" value="${q.option4}" required> 
                    ${q.option4}
                </label>
            </div>
        `;
        container.appendChild(div);
    });
}

// Submit Quiz Responses
async function submitQuizResponses(event) {
    event.preventDefault();
    if(!currentQuizId) return;

    const form = document.getElementById('takeQuizForm');
    const formData = new FormData(form);
    let responses = [];

    // The backend expects List<Response>. A Response typically has {id: questionId, response: selectedOption}
    for (let key of formData.keys()) {
        if(key.startsWith('q_')) {
            const questionId = key.replace('q_', '');
            const answer = formData.get(key);
            responses.push({
                id: questionId,
                response: answer
            });
        }
    }

    try {
        const res = await fetch(`/quiz/submit/${currentQuizId}`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(responses)
        });

        if(res.ok) {
            const score = await res.text();
            document.getElementById('quizFormSection').style.display = 'none';
            document.getElementById('resultSection').style.display = 'block';
            document.getElementById('scoreDisplay').textContent = score;
        } else {
            throw new Error("Failed to submit");
        }
    } catch(err) {
        console.error(err);
        showAlert("Failed to submit quiz", "error");
    }
}
