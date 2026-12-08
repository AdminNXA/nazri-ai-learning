(() => {
  "use strict";

  // Publishable key only. Never put a Supabase service_role/secret key in browser code.
  const SUPABASE_URL = "https://aqpjmimbspaydlwnplya.supabase.co";
  const SUPABASE_ANON_KEY = "sb_publishable_E3C3QnWnG7q-oGvqo38Nbg_O6WqkD5k";

  const subjects = [
    ["Bahasa Melayu","文"],["English","A"],["Matematik","＋"],["Sains","⚛"],
    ["Sejarah","◷"],["Geografi","⌖"],["Pendidikan Islam","☾"],["Pendidikan Moral","◇"],
    ["Reka Bentuk & Teknologi","⚙"],["Asas Sains Komputer","⌘"],["Pendidikan Seni Visual","✎"],
    ["Pendidikan Jasmani","↗"],["Bahasa Arab","ع"]
  ];
  const demoRanks = [["Aisyah M.","1,240 XP"],["Daniel R.","980 XP"],["Hana S.","850 XP"]];

  const $ = id => document.getElementById(id);
  let supabase = null;
  let currentUser = null;
  let currentProfile = null;
  let authMode = "signup";

  function setMessage(message, isError=false) {
    const el = $("auth-message");
    if (!el) return;
    el.textContent = message;
    el.style.color = isError ? "#ff9c9c" : "#64e4e6";
  }
  function setConnection(text, ok=false) {
    const el = $("connection-status");
    if (!el) return;
    el.innerHTML = `<i style="background:${ok ? "#8fe3ae" : "#e8b85e"}"></i> ${text}`;
  }
  function fillStaticContent() {
    const grid = $("subject-grid");
    const tutorSubject = $("tutor-subject");
    if (grid) grid.innerHTML = subjects.map(([name, icon]) => `<div class="subject-chip"><span>${icon}</span>${name}</div>`).join("");
    if (tutorSubject) tutorSubject.innerHTML = subjects.map(([name]) => `<option>${name}</option>`).join("");
    const ranking = $("ranking-list");
    if (ranking) ranking.innerHTML = demoRanks.map((r,i) => `<div class="rank-row"><span class="rank-num">${i+1}</span><b>${r[0]}</b><span>${r[1]}</span></div>`).join("");
  }
  function openDialog(id) { const d=$(id); if(d && !d.open) d.showModal(); }
  function closeDialog(id) { const d=$(id); if(d && d.open) d.close(); }
  function updateAuthMode(mode) {
    authMode = mode;
    const signup = mode === "signup";
    $("auth-title").textContent = signup ? "Cipta akaun" : "Selamat kembali";
    $("auth-intro").textContent = signup ? "Mulakan perjalanan pembelajaran anda." : "Log masuk ke ruang pembelajaran anda.";
    $("signup-fields").classList.toggle("hidden", !signup);
    $("full-name").required = signup;
    $("auth-submit").textContent = signup ? "Daftar akaun" : "Log masuk";
    $("auth-toggle").textContent = signup ? "Sudah ada akaun? Log masuk" : "Belum ada akaun? Daftar";
    $("password").autocomplete = signup ? "new-password" : "current-password";
    setMessage("");
  }
  function safeText(value) {
    return String(value ?? "").replace(/[&<>"']/g, c => ({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
  }
  async function loadProfile() {
    if (!supabase || !currentUser) return;
    const { data, error } = await supabase.from("profiles").select("*").eq("id", currentUser.id).maybeSingle();
    if (error) { console.warn("Profile lookup:", error.message); return; }
    currentProfile = data;
    renderAccount();
  }
  function renderAccount() {
    const signedIn = !!currentUser;
    $("signout").classList.toggle("hidden", !signedIn);
    $("auth-open").classList.toggle("hidden", signedIn);
    $("welcome").textContent = signedIn ? `Selamat datang, ${currentProfile?.full_name || currentUser.email}` : "Sediakan ruang pembelajaran anda";
    $("profile-summary").textContent = signedIn
      ? `${currentProfile?.account_type === "parent" ? "Ibu bapa / penjaga" : "Akaun pelajar"} • ${currentProfile?.school_level || "Tahap belum ditetapkan"} • ${currentUser.email}`
      : "Daftar akaun untuk menyediakan profil pelajar atau ibu bapa.";
  }
  async function restoreSession() {
    if (!supabase) return;
    const { data, error } = await supabase.auth.getSession();
    if (error) console.warn(error.message);
    currentUser = data?.session?.user || null;
    if (currentUser) await loadProfile();
    renderAccount();
  }
  async function submitAuth(event) {
    event.preventDefault();
    if (!supabase) { setMessage("Sambungan Supabase belum tersedia. Semak URL dan publishable key.", true); return; }
    const button = $("auth-submit");
    button.disabled = true;
    button.textContent = "Sila tunggu…";
    try {
      const email = $("email").value.trim();
      const password = $("password").value;
      if (authMode === "login") {
        const { data, error } = await supabase.auth.signInWithPassword({ email, password });
        if (error) throw error;
        currentUser = data.user;
        await loadProfile();
        closeDialog("auth-dialog");
        renderAccount();
        return;
      }

      const accountType = $("account-type").value;
      const guardianEmail = $("guardian-email").value.trim();
      if (accountType === "student" && !guardianEmail) {
        throw new Error("Masukkan emel ibu bapa/penjaga. Pengesahan sebenar masih perlu dilengkapkan sebelum penggunaan produksi.");
      }
      const metadata = {
        full_name: $("full-name").value.trim(),
        phone: $("phone").value.trim(),
        account_type: accountType,
        state: $("state").value,
        ppd: $("ppd").value.trim(),
        school_name: $("school-name").value.trim(),
        school_level: $("school-level").value,
        preferred_language: $("preferred-language").value,
        guardian_email: guardianEmail,
        guardian_consent_status: accountType === "student" ? "pending" : "not_provided"
      };
      const { data, error } = await supabase.auth.signUp({
        email, password, options: { data: metadata }
      });
      if (error) throw error;
      if (data.session) {
        currentUser = data.user;
        await loadProfile();
        renderAccount();
        closeDialog("auth-dialog");
        alert("Akaun berjaya didaftarkan. Sila semak profil anda.");
      } else {
        setMessage("Pendaftaran diterima. Semak emel untuk pautan pengesahan sebelum log masuk. Profil akan diwujudkan secara automatik selepas akaun Auth dicipta.");
      }
    } catch (error) {
      setMessage(error.message || "Tidak berjaya. Sila cuba lagi.", true);
    } finally {
      button.disabled = false;
      button.textContent = authMode === "signup" ? "Daftar akaun" : "Log masuk";
    }
  }
  async function signOut() {
    if (!supabase) return;
    const { error } = await supabase.auth.signOut();
    if (error) { alert(error.message); return; }
    currentUser = null; currentProfile = null; renderAccount();
  }
  function showProfile() {
    const box = $("profile-details");
    if (!currentUser) {
      box.textContent = "Log masuk untuk melihat profil.";
    } else {
      const p = currentProfile || {};
      box.innerHTML = `<b>Nama:</b> ${safeText(p.full_name || "Belum ditetapkan")}<br><b>Emel:</b> ${safeText(currentUser.email)}<br><b>Jenis akaun:</b> ${safeText(p.account_type || "-")}<br><b>Sekolah:</b> ${safeText(p.school_name || "-")}<br><b>Tahap:</b> ${safeText(p.school_level || "-")}<br><b>Negeri:</b> ${safeText(p.state || "-")}<br><b>Status persetujuan penjaga:</b> ${safeText(p.guardian_consent_status || "-")}`;
    }
    openDialog("profile-dialog");
  }
  function tutorPreview() {
    const question = $("tutor-question").value.trim();
    const answer = $("tutor-answer");
    if (!question) { answer.textContent = "Sila taip soalan dahulu."; return; }
    answer.textContent = "Terima kasih! Soalan anda telah diterima dalam pratonton ini.\n\nAI Tutor sebenar belum disambungkan. Untuk mengaktifkannya, kita perlu membina backend/API yang menyimpan kunci AI secara rahsia, menambah kawalan keselamatan dan menguji jawapan berdasarkan DSKP KPM. Jangan masukkan maklumat peribadi dalam ruangan ini buat masa ini.";
  }
  function init() {
    fillStaticContent();
    document.querySelectorAll("[data-close]").forEach(btn => btn.addEventListener("click", () => closeDialog(btn.dataset.close)));
    $("auth-open").addEventListener("click", () => { updateAuthMode("login"); openDialog("auth-dialog"); });
    $("hero-register").addEventListener("click", () => { updateAuthMode("signup"); openDialog("auth-dialog"); });
    $("auth-toggle").addEventListener("click", () => updateAuthMode(authMode === "signup" ? "login" : "signup"));
    $("auth-form").addEventListener("submit", submitAuth);
    $("signout").addEventListener("click", signOut);
    $("profile-open").addEventListener("click", showProfile);
    $("ask-tutor").addEventListener("click", tutorPreview);

    if (window.supabase && SUPABASE_URL.startsWith("https://") && SUPABASE_ANON_KEY.startsWith("sb_publishable_")) {
      supabase = window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
      setConnection("Supabase ready", true);
      restoreSession();
      supabase.auth.onAuthStateChange((_event, session) => {
        currentUser = session?.user || null;
        if (!currentUser) { currentProfile = null; renderAccount(); }
      });
    } else {
      setConnection("Demo mode", false);
      renderAccount();
    }
  }
  document.addEventListener("DOMContentLoaded", init);
})();