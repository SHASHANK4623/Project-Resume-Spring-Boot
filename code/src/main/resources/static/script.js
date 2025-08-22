// script.js - cleaned and simplified

let currentUser = null;
let currentProblem = null;
const API_BASE = "http://localhost:8080/api";

document.addEventListener("DOMContentLoaded", () => {
  loadProblems();
  loadLeaderboard();

  const savedUser = localStorage.getItem("currentUser");
  if (savedUser) {
    currentUser = JSON.parse(savedUser);
    updateNavigation();
    loadUserProfile();
  }
});

// Navigation
function showSection(sectionId) {
  document.querySelectorAll(".section").forEach((section) => {
    section.classList.remove("active");
  });
  document.getElementById(sectionId).classList.add("active");

  if (sectionId === "problems") {
    loadProblems();
  } else if (sectionId === "leaderboard") {
    loadLeaderboard();
  } else if (sectionId === "profile" && currentUser) {
    loadUserProfile();
  }
}

function updateNavigation() {
  const navMenu = document.querySelector(".nav-menu");
  if (currentUser) {
    navMenu.innerHTML = `
      <a href="#" class="nav-link" onclick="showSection('home')">Home</a>
      <a href="#" class="nav-link" onclick="showSection('problems')">Problems</a>
      <a href="#" class="nav-link" onclick="showSection('leaderboard')">Leaderboard</a>
      <a href="#" class="nav-link" onclick="showSection('profile')">Profile</a>
      <a href="#" class="nav-link" onclick="logout()">Logout</a>
    `;
  }
}

// Auth
async function handleLogin(event) {
  event.preventDefault();
  const email = document.getElementById("login-email").value;
  const password = document.getElementById("login-password").value;

  try {
    const response = await fetch(`${API_BASE}/users/login`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ email, password }),
    });

    if (response.ok) {
      const user = await response.json();
      currentUser = user;
      localStorage.setItem("currentUser", JSON.stringify(user));
      updateNavigation();
      showSection("home");
      alert("Login successful!");
    } else {
      alert("Login failed. Please check your credentials.");
    }
  } catch (error) {
    alert("Login failed. Please try again.");
  }
}

async function handleRegister(event) {
  event.preventDefault();
  const name = document.getElementById("register-name").value;
  const email = document.getElementById("register-email").value;
  const password = document.getElementById("register-password").value;

  try {
    const response = await fetch(`${API_BASE}/users/register`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ name, email, password }),
    });

    if (response.ok) {
      alert("Registration successful! Please login.");
      showAuthTab("login");
    } else {
      alert("Registration failed. Email might already exist.");
    }
  } catch (error) {
    alert("Registration failed. Please try again.");
  }
}

function logout() {
  currentUser = null;
  localStorage.removeItem("currentUser");
  location.reload();
}

function showAuthTab(tabName) {
  document.querySelectorAll(".tab-button").forEach((btn) => {
    btn.classList.remove("active");
  });
  event.target.classList.add("active");

  document.querySelectorAll(".auth-form").forEach((form) => {
    form.classList.remove("active");
  });
  document.getElementById(tabName + "-form").classList.add("active");
}

// Problems
async function loadProblems() {
  try {
    const response = await fetch(`${API_BASE}/problems`);
    const problems = await response.json();
    displayProblems(problems);
  } catch (error) {
    console.error("Error loading problems:", error);
    // ❌ remove displaySampleProblems(); here
  }
}

function displayProblems(problems) {
  const problemsList = document.getElementById("problems-list");
  problemsList.innerHTML = problems
    .map(
      (p) => `
      <div class="problem-card" onclick="showProblemDetail(${p.id})">
        <h3>${p.title}</h3>
        <div class="problem-meta">
          <span class="difficulty-badge ${p.difficulty}">${p.difficulty}</span>
          <span class="problem-tags">${p.tags || ""}</span>
        </div>
        <p>${(p.description || "").substring(0, 100)}...</p>
      </div>
    `
    )
    .join("");
}

async function showProblemDetail(problemId) {
  if (!currentUser) {
    alert("Please login to view problem details.");
    showSection("login");
    return;
  }

  try {
    await loadProblemWithSolutions(problemId);
    currentProblem = { id: problemId };
    showSection("problem-detail");
  } catch (error) {
    alert("Failed to load problem. Please try again.");
  }
}

async function loadProblemWithSolutions(problemId) {
  const res = await fetch(`/api/solutions/problem/${problemId}`);
  const data = await res.json();

  // Fill problem info
  document.getElementById("problem-title").innerText = data.title;
  document.getElementById("problem-difficulty").innerText = data.difficulty;
  document.getElementById("problem-difficulty").className = "difficulty-badge " + data.difficulty;
  document.getElementById("problem-tags").innerText = data.tags;
  document.getElementById("problem-description").innerText = data.description;
  document.getElementById("sample-input").innerText = data.sampleInput;
  document.getElementById("sample-output").innerText = data.sampleOutput;

  // Render solutions
  const buttonsDiv = document.querySelector(".solution-buttons");
  const contentsDiv = document.querySelector(".solution-contents");
  buttonsDiv.innerHTML = "";
  contentsDiv.innerHTML = "";

  data.solutions.forEach((s, i) => {
    const btn = document.createElement("button");
    btn.innerText = s.name;
    btn.onclick = () => showSolution(i);
    buttonsDiv.appendChild(btn);

    const div = document.createElement("div");
    div.id = `solution-${i}`;
    div.className = "solution-content";
    div.innerHTML = `
      <h4>${s.name}</h4>
      <p><b>Logic:</b> ${s.logic}</p>
      <p><b>Time Complexity:</b> ${s.timeComplexity}</p>
      <p><b>Space Complexity:</b> ${s.spaceComplexity}</p>
      <p><b>Example:</b> ${s.example}</p>
    `;
    contentsDiv.appendChild(div);
  });

  showSolution(0);
}

function showSolution(index) {
  document.querySelectorAll(".solution-content").forEach((el) => el.classList.remove("active"));
  document.querySelectorAll(".solution-buttons button").forEach((el) => el.classList.remove("active"));

  document.getElementById(`solution-${index}`).classList.add("active");
  document.querySelectorAll(".solution-buttons button")[index].classList.add("active");
}

function filterProblems() {
  const difficulty = document.getElementById("difficulty-filter").value;
  const cards = document.querySelectorAll(".problem-card");

  cards.forEach((card) => {
    const diff = card.querySelector(".difficulty-badge").textContent;
    card.style.display = !difficulty || diff === difficulty ? "block" : "none";
  });
}

// Leaderboard
async function loadLeaderboard() {
  try {
    const res = await fetch(`${API_BASE}/users/leaderboard`);
    const users = await res.json();
    displayLeaderboard(users);
  } catch {
    alert("Failed to load leaderboard.");
  }
}

function displayLeaderboard(users) {
  const leaderboardList = document.getElementById("leaderboard-list");
  leaderboardList.innerHTML = users
    .map(
      (u, i) => `
      <div class="leaderboard-item">
        <div class="leaderboard-rank">#${i + 1}</div>
        <div class="leaderboard-name">${u.name}</div>
        <div class="leaderboard-stats">
          <span>${u.problemsSolved} solved</span>
          <span>${u.accuracy.toFixed(1)}% accuracy</span>
        </div>
      </div>
    `
    )
    .join("");
}

// Profile
async function loadUserProfile() {
  if (!currentUser) return;

  try {
    const userRes = await fetch(`${API_BASE}/users/${currentUser.id}`);
    if (userRes.ok) {
      const user = await userRes.json();
      displayUserProfile(user);
    }

    const submissionsRes = await fetch(`${API_BASE}/user/${currentUser.id}/submissions`);
    if (submissionsRes.ok) {
      const submissions = await submissionsRes.json();
      displayUserSubmissions(submissions);
    }
  } catch {
    alert("Failed to load profile.");
  }
}

function displayUserProfile(user) {
  document.getElementById("profile-name").textContent = user.name;
  document.getElementById("problems-solved").textContent = user.problemsSolved || 0;
  document.getElementById("accuracy").textContent = (user.accuracy || 0).toFixed(1) + "%";
  document.getElementById("total-submissions").textContent = user.totalSubmissions || 0;
}

function displayUserSubmissions(submissions) {
  const submissionsList = document.getElementById("submissions-list");
  if (submissions.length === 0) {
    submissionsList.innerHTML = "<p>No submissions yet. Start solving problems!</p>";
    return;
  }

  submissionsList.innerHTML = submissions
    .slice(0, 10)
    .map(
      (s) => `
      <div class="submission-item">
        <div>
          <strong>${s.problem.title}</strong>
          <div style="font-size: 0.9em; color: #666;">${new Date(s.submittedAt).toLocaleDateString()}</div>
        </div>
        <div>
          <span class="status-badge ${s.status}">${s.status}</span>
          <div style="font-size: 0.8em; color: #666;">${s.executionTime}ms</div>
        </div>
      </div>
    `
    )
    .join("");
}
