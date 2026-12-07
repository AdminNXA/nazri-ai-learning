
document.addEventListener("DOMContentLoaded", () => {
  const subjects = [
    ["Mathematics", "➗", "Numbers, operations, problem solving"],
    ["Bahasa Melayu", "文", "Reading, writing and grammar"],
    ["English", "A", "Reading, writing and communication"],
    ["Science", "⚛", "Explore science and discovery"],
    ["Sejarah", "⌛", "Malaysia and world history"],
    ["Pendidikan Islam", "☾", "Islamic education and values"],
    ["Pendidikan Moral", "◇", "Values and character"],
    ["RBT / ASK", "⌘", "Design, technology and computing"],
    ["Geografi", "⌖", "Places, people and environment"],
    ["Additional Mathematics", "∑", "Advanced mathematical thinking"],
    ["Physics", "⚡", "Matter, energy and motion"],
    ["Chemistry", "⚗", "Elements, reactions and materials"],
    ["Biology", "♧", "Life and living systems"]
  ];

  const states = [
    "Johor", "Kedah", "Kelantan", "Melaka", "Negeri Sembilan",
    "Pahang", "Perak", "Perlis", "Pulau Pinang", "Sabah",
    "Sarawak", "Selangor", "Terengganu", "W.P. Kuala Lumpur",
    "W.P. Labuan", "W.P. Putrajaya"
  ];

  const demoRanks = [
    ["Aiman", "1,250"],
    ["Sara", "1,120"],
    ["Danish", "980"],
    ["Alya", "870"],
    ["Hana", "760"]
  ];

  const get = id => document.getElementById(id);

  // Display subjects
  const subjectGrid = get("subject-grid");

  if (subjectGrid) {
    subjectGrid.innerHTML = subjects.map(subject => `
      <article class="subject-card">
        <div class="subject-icon">${subject[1]}</div>
        <h3>${subject[0]}</h3>
        <p>${subject[2]}</p>
      </article>
    `).join("");
  }

  // AI Tutor subject list
  const tutorSubject = get("tutor-subject");

  if (tutorSubject) {
    tutorSubject.innerHTML = subjects.map(subject =>
      `<option value="${subject[0]}">${subject[0]}</option>`
    ).join("");
  }

  // State list
  const stateSelect = get("state");

  if (stateSelect) {
    stateSelect.innerHTML =
      '<option value="">Select state</option>' +
      states.map(state => `<option value="${state}">${state}</option>`).join("");
  }

  // Leaderboard
  const rankingList = get("ranking-list");

  function renderRanks() {
    if (!rankingList) return;

    rankingList.innerHTML = demoRanks.map((rank, index) => `
      <div class="rank-row">
        <div class="rank-left">
          <span class="rank-number">${["🥇", "🥈", "🥉", 4, 5][index]}</span>
          <b>${rank[0]}</b>
        </div>
        <span class="rank-xp">${rank[1]} XP</span>
      </div>
    `).join("");
  }

  renderRanks();

  document.querySelectorAll("[data-period]").forEach(button => {
    button.addEventListener("click", () => {
      document.querySelectorAll("[data-period]").forEach(item =>
        item.classList.remove("active")
      );

      button.classList.add("active");
      renderRanks();
    });
  });

  // AI Tutor demo
  const askTutor = get("ask-tutor");

  if (askTutor) {
    askTutor.addEventListener("click", () => {
      const question = get("tutor-question");
      const answer = get("tutor-answer");
      const language = get("tutor-language");

      if (!question || !answer || !language) return;

      if (!question.value.trim()) {
        answer.textContent = "Sila masukkan soalan terlebih dahulu.";
        return;
      }

      answer.textContent = language.value === "English"
        ? "Thank you for your question. The live AI Tutor will be connected in a future development phase. This is currently a demo."
        : "Terima kasih atas soalan anda. AI Tutor sebenar akan disambungkan dalam fasa pembangunan seterusnya. Ini masih paparan demo.";
    });
  }

  // Demo profile
  const profileForm = get("profile-form");

  if (profileForm) {
    profileForm.addEventListener("submit", event => {
      event.preventDefault();

      const name = get("full-name");
      const welcome = get("welcome");

      if (name && welcome) {
        welcome.textContent = "Welcome, " + name.value.trim().split(" ")[0];
      }

      alert("Demo profile saved in this page only. Supabase registration is not connected yet.");
    });
  }

  // Open profile section
  const openRegister = get("open-register");

  if (openRegister) {
    openRegister.addEventListener("click", () => {
      get("profile")?.scrollIntoView({ behavior: "smooth" });
    });
  }

  console.log("NAZRIX AI LEARNING loaded successfully.");
});
