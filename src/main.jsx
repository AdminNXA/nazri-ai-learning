import React, { useEffect, useMemo, useState } from "react";
import { createRoot } from "react-dom/client";
import { createClient } from "@supabase/supabase-js";
import {
  BookOpen, Trophy, Users, Brain, GraduationCap, ShieldCheck, LogOut,
  Menu, Star, Target, ChevronRight, Lock, Mail, Phone, User, Play,
  Medal, BarChart3, Sparkles, Home, ClipboardList, CheckCircle2,
  XCircle, ArrowLeft, Loader2, School, MapPin, Award, RefreshCw
} from "lucide-react";
import "./style.css";


const APP_STYLES = `
:root{font-family:Inter,ui-sans-serif,system-ui,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;color:#edf4ff;background:#071326;font-synthesis:none}
*{box-sizing:border-box}body{margin:0;background:#071326;color:#edf4ff}button,input,select{font:inherit}button{cursor:pointer}
.nxa-app{min-height:100vh;background:#071326;display:flex}.nxa-sidebar{width:252px;flex-shrink:0;background:#09182b;border-right:1px solid rgba(163,190,224,.13);padding:25px 17px;display:flex;flex-direction:column;min-height:100vh;position:sticky;top:0;height:100vh}
.nxa-side-brand{display:flex;align-items:center;gap:11px;padding:0 8px 35px}.nxa-side-brand b{display:block;letter-spacing:2px}.nxa-side-brand small{display:block;color:#8da3c0;font-size:10px;letter-spacing:2px}.nxa-brand-mark{width:48px;height:48px;border-radius:15px;background:linear-gradient(135deg,#5ce1e6,#7189ff);display:grid;place-items:center;color:#071326}
.nxa-nav-label,.eyebrow{font-size:10px;letter-spacing:1.8px;font-weight:800;color:#6cdbdf}.nxa-nav-label{padding:0 12px 12px}.nxa-nav{border:0;background:transparent;color:#9eb0ca;padding:13px 12px;border-radius:12px;text-align:left;display:flex;align-items:center;gap:12px;margin:3px 0}.nxa-nav.active,.nxa-nav:hover{background:#142b46;color:#72e1e5}.nxa-side-bottom{margin-top:auto}.nxa-user-mini{display:flex;align-items:center;gap:10px;padding:15px 5px;border-top:1px solid #20344d}.nxa-user-mini b{display:block;font-size:12px;max-width:145px;overflow:hidden;text-overflow:ellipsis}.nxa-user-mini small{color:#91a4bf}.avatar{width:35px;height:35px;border-radius:50%;display:grid;place-items:center;background:#203c5d;color:#76e3e7;font-weight:800}.nxa-logout{width:100%;display:flex;gap:10px;align-items:center;padding:12px;border:1px solid #263b55;background:transparent;color:#c0cee0;border-radius:10px}
.nxa-main{min-width:0;flex:1}.nxa-topbar{height:76px;border-bottom:1px solid rgba(163,190,224,.12);display:flex;align-items:center;justify-content:space-between;padding:0 4.5%;background:#09182b}.nxa-topbar b{color:#fff}.muted,.nxa-topbar .muted{color:#93a7c2}.top-actions{display:flex;align-items:center;gap:15px}.nxa-chip{display:inline-flex;align-items:center;gap:6px;padding:7px 11px;border:1px solid #2a4563;border-radius:30px;color:#9ce7e7;font-size:11px}.nxa-content{max-width:1180px;margin:auto;padding:34px 4.5% 70px}.nxa-hero{min-height:285px;border:1px solid #24405e;border-radius:22px;padding:38px 45px;background:radial-gradient(circle at 85% 20%,#244c69 0,transparent 34%),linear-gradient(120deg,#102a46,#0c1e35);display:flex;justify-content:space-between;align-items:center;overflow:hidden}.nxa-hero h1{font-size:clamp(30px,4vw,46px);line-height:1.13;margin:13px 0}.nxa-hero h1 span{color:#70e2e5}.nxa-hero p:not(.eyebrow){color:#a8bad1}.hero-art{width:220px;height:220px;display:grid;place-items:center}.hero-orbit{width:160px;height:160px;border:1px solid #4e9eaf;border-radius:50%;display:grid;place-items:center;color:#73e3e6;box-shadow:0 0 65px #4acbd333;position:relative}.star-one{position:absolute;right:-12px;top:10px;color:#f4cf80}.star-two{position:absolute;left:-20px;bottom:17px;color:#a8b6ff}
.nxa-primary{display:inline-flex;align-items:center;justify-content:center;gap:9px;border:0;border-radius:11px;padding:12px 18px;background:linear-gradient(100deg,#60dce0,#8297ff);color:#071326;font-weight:800;margin-top:14px}.nxa-primary:disabled{opacity:.4;cursor:not-allowed}.nxa-stat-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:15px;margin:20px 0}.nxa-stat{background:#0d2038;border:1px solid #1e3855;border-radius:16px;padding:18px;display:flex;align-items:center;gap:14px}.stat-icon{width:42px;height:42px;border-radius:12px;background:#173b50;color:#74e0e3;display:grid;place-items:center}.nxa-stat small,.profile-grid small{display:block;color:#8ea4c0;font-size:11px}.nxa-stat strong{font-size:23px;display:block;margin-top:4px}
.nxa-panel{background:#0c1d33;border:1px solid #203a56;border-radius:18px;padding:24px;margin:18px 0}.nxa-panel h2{margin:0 0 18px;font-size:20px}.section-heading{display:flex;justify-content:space-between;align-items:center;gap:12px;margin-bottom:18px}.section-heading h2{margin:4px 0 0}.profile-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:20px}.profile-grid b{display:block;margin-top:6px;font-size:13px}.nxa-level-strip{display:flex;gap:10px;flex-wrap:wrap}.level-pill{display:flex;align-items:center;gap:8px;color:#b8c8dc;background:#142b46;padding:8px 12px;border-radius:10px;font-size:12px}.level-pill span,.level-number{width:25px;height:25px;border-radius:8px;background:#244c65;color:#8ce8e8;display:grid;place-items:center;font-weight:800}
.page-title{margin:5px 0 24px}.page-title h1{font-size:32px;margin:7px 0}.small{font-size:12px}.nxa-level-grid{display:grid;grid-template-columns:repeat(6,1fr);gap:10px}.level-card{border:1px solid #29445f;background:#102640;border-radius:13px;padding:13px 8px;color:#e8f2ff;display:flex;align-items:center;flex-direction:column;gap:7px}.level-card.selected,.subject-card.selected{border-color:#68dfe4;background:#16364b;box-shadow:0 0 0 1px #68dfe455}.level-card small,.subject-card small{color:#8fa8c3}.level-card.locked{opacity:.35;cursor:not-allowed}.nxa-subject-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:11px}.subject-card{position:relative;min-height:112px;text-align:left;border:1px solid #29445f;background:#102640;color:#e9f2ff;border-radius:13px;padding:16px;display:flex;flex-direction:column;gap:8px}.subject-card>svg{color:#6ce0e3}.subject-check{position:absolute;right:12px;top:12px;color:#6ce0a7!important}.nxa-exam-bar{display:flex;align-items:center;justify-content:space-between;gap:15px;border-top:1px solid #263e58;margin-top:20px;padding-top:18px}.nxa-exam-bar small{display:block;color:#91a8c4;margin-top:5px}.nxa-warning{color:#f0c87b;font-size:12px}.nxa-alert{padding:12px 14px;border-radius:10px;margin:12px 0;font-size:13px}.nxa-alert.error{background:#4a202b;color:#ffc3cb;border:1px solid #8e394b}.nxa-alert.success{background:#153c35;color:#a9f2d3;border:1px solid #286b5a}.nxa-alert button{float:right;border:0;background:transparent;color:inherit}
.nxa-auth-bg{min-height:100vh;background:radial-gradient(circle at 50% 0,#1a4260 0,#071326 55%);display:grid;place-items:center;padding:25px}.nxa-auth-wrap{width:100%;max-width:570px}.nxa-auth-card{background:#0c1e34;border:1px solid #29435e;border-radius:22px;padding:30px;box-shadow:0 25px 80px #0006}.nxa-auth-card h1{letter-spacing:2px;margin:10px 0}.nxa-auth-card h1 span{color:#72e1e5}.nxa-auth-card>.muted{margin-top:0}.nxa-tabs{display:flex;gap:8px;margin:22px 0}.nxa-tabs button{flex:1;padding:11px;border:1px solid #29445f;background:#102640;color:#9db1cc;border-radius:10px}.nxa-tabs button.active{color:#071326;background:#72e1e5;border-color:#72e1e5;font-weight:800}.nxa-form{display:grid;grid-template-columns:1fr 1fr;gap:13px}.nxa-field{display:flex;flex-direction:column;gap:7px;font-size:12px;color:#b8c9dd}.nxa-field span{display:flex;align-items:center;gap:7px}.nxa-field input,.nxa-field select{width:100%;border:1px solid #2b4662;background:#08172a;color:#edf4ff;padding:12px;border-radius:9px;outline:none}.nxa-form>.nxa-primary{grid-column:1/-1}.nxa-footnote{font-size:10px;color:#7f94b0;line-height:1.5;margin-bottom:0}
.nxa-question{background:#0d2038;border:1px solid #29445f;border-radius:16px;padding:22px;margin:14px 0}.question-top{display:flex;justify-content:space-between;color:#72e1e5;font-size:10px;font-weight:800;letter-spacing:1px}.question-top small{color:#8da5c1}.nxa-question h3{font-size:18px;margin:17px 0}.answer-grid{display:grid;grid-template-columns:1fr 1fr;gap:9px}.answer-grid button{display:flex;align-items:center;gap:10px;text-align:left;padding:12px;border-radius:10px;border:1px solid #2a4562;background:#102640;color:#eaf2ff}.answer-grid button.chosen{border-color:#70e2e5;background:#183b50}.answer-grid button span{width:25px;height:25px;border-radius:7px;background:#24435f;display:grid;place-items:center;color:#7ee5e6;font-weight:800}.nxa-progress{height:7px;background:#203751;border-radius:10px;overflow:hidden}.nxa-progress span{display:block;height:100%;background:#6de0e4}.submit-exam{width:100%;padding:15px}.nxa-back{display:inline-flex;align-items:center;gap:7px;background:none;border:0;color:#9fc0d9;padding:0 0 15px}.result-panel{text-align:center;padding:55px 25px}.result-icon{width:80px;height:80px;margin:auto;border-radius:25px;background:#25465a;color:#f2d18c;display:grid;place-items:center}.result-panel h1{font-size:54px;margin:10px}.record-row{display:flex;justify-content:space-between;align-items:center;padding:14px 0;border-bottom:1px solid #243c56}.record-row:last-child{border:0}.record-row small{display:block;color:#8ea5c0;margin-top:5px}.record-row strong{color:#7be3df}.empty-state{text-align:center;padding:65px 25px}.empty-state>svg{color:#f2d18c}.mobile-menu,.mobile-close{display:none}.nxa-loading{min-height:100vh;display:flex;align-items:center;justify-content:center;gap:12px;background:#071326;color:#c9d8ea}.spin{animation:spin 1s linear infinite}@keyframes spin{to{transform:rotate(360deg)}}
@media(max-width:850px){.nxa-sidebar{position:fixed;z-index:20;left:-270px;transition:left .2s}.nxa-sidebar.show{left:0}.mobile-menu,.mobile-close{display:inline-flex;background:none;border:0;color:#dceaff}.mobile-close{margin-left:auto}.nxa-topbar{gap:10px;padding:0 18px}.nxa-content{padding:22px 16px 50px}.nxa-hero{padding:26px;min-height:240px}.hero-art{width:130px}.hero-orbit{width:110px;height:110px}.nxa-level-grid{grid-template-columns:repeat(4,1fr)}}
@media(max-width:560px){.nxa-stat-grid{grid-template-columns:1fr}.profile-grid{grid-template-columns:1fr 1fr}.nxa-subject-grid{grid-template-columns:1fr 1fr}.nxa-hero{padding:22px}.hero-art{display:none}.nxa-form{grid-template-columns:1fr}.nxa-form>.nxa-primary{grid-column:auto}.nxa-auth-card{padding:22px}.nxa-level-grid{grid-template-columns:repeat(3,1fr)}.nxa-exam-bar{align-items:flex-start;flex-direction:column}.nxa-exam-bar .nxa-primary{width:100%}.answer-grid{grid-template-columns:1fr}.top-actions .nxa-chip{display:none}}
`;

const SUPABASE_URL = import.meta.env.VITE_SUPABASE_URL;
const SUPABASE_KEY = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY;
const supabase = SUPABASE_URL && SUPABASE_KEY
  ? createClient(SUPABASE_URL, SUPABASE_KEY)
  : null;

const PASS_MARK = 16;
const EXAM_SIZE = 20;
const STATES = [
  "Johor", "Kedah", "Kelantan", "Melaka", "Negeri Sembilan", "Pahang",
  "Perak", "Perlis", "Pulau Pinang", "Sabah", "Sarawak", "Selangor",
  "Terengganu", "W.P. Kuala Lumpur", "W.P. Labuan", "W.P. Putrajaya"
];
const SUBJECTS = [
  "Mathematics", "Bahasa Melayu", "English", "Science", "Sejarah"
];
const LEVELS = Array.from({ length: 11 }, (_, i) => ({
  number: i + 1,
  label: i < 6 ? `Darjah ${i + 1}` : `Tingkatan ${i - 5}`,
  curriculum: i < 6 ? "KSSR" : "KSSM"
}));

// A small starter set is included for interface testing only.
// A subject assessment is enabled only when 20 distinct questions exist.
const QUESTION_BANK = {
  "1|Mathematics": [
    ["What is 2 + 3?", ["4", "5", "6", "7"], 1],
    ["What is 7 - 4?", ["2", "3", "4", "5"], 1],
    ["What is 3 + 6?", ["8", "9", "10", "11"], 1],
    ["Which number is greatest?", ["12", "8", "15", "10"], 2],
    ["What is 5 + 5?", ["9", "10", "11", "12"], 1],
    ["What is 10 - 6?", ["3", "4", "5", "6"], 1],
    ["How many sides does a triangle have?", ["2", "3", "4", "5"], 1],
    ["What comes after 19?", ["18", "20", "21", "22"], 1],
    ["What is 4 + 4?", ["6", "7", "8", "9"], 2],
    ["Which is an even number?", ["3", "5", "8", "9"], 2]
  ]
};

function shuffle(items) {
  const a = [...items];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

function App() {
  const [session, setSession] = useState(null);
  const [profile, setProfile] = useState(null);
  const [authMode, setAuthMode] = useState("login");
  const [page, setPage] = useState("dashboard");
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");
  const [mobileMenu, setMobileMenu] = useState(false);
  const [level, setLevel] = useState(1);
  const [subject, setSubject] = useState("Mathematics");
  const [exam, setExam] = useState(null);
  const [answers, setAnswers] = useState({});
  const [progress, setProgress] = useState([]);
  const [attempts, setAttempts] = useState([]);

  const [form, setForm] = useState({
    full_name: "", email: "", password: "", student_id: "",
    state: "", district: "", school_name: "", school_level: "Darjah 1",
    religious_subject: "Islam"
  });

  useEffect(() => {
    if (!supabase) {
      setLoading(false);
      setError("Supabase belum dikonfigurasi. Semak Vercel Environment Variables.");
      return;
    }
    let alive = true;
    supabase.auth.getSession().then(({ data, error: e }) => {
      if (!alive) return;
      if (e) setError(e.message);
      setSession(data?.session || null);
      if (!data?.session) setLoading(false);
    });
    const { data: listener } = supabase.auth.onAuthStateChange((_event, nextSession) => {
      if (!alive) return;
      setSession(nextSession);
      if (!nextSession) {
        setProfile(null);
        setProgress([]);
        setAttempts([]);
        setPage("dashboard");
        setLoading(false);
      }
    });
    return () => {
      alive = false;
      listener?.subscription?.unsubscribe();
    };
  }, []);

  useEffect(() => {
    if (!session?.user || !supabase) return;
    let alive = true;
    (async () => {
      setLoading(true);
      setError("");
      const { data: p, error: pe } = await supabase
        .from("profiles")
        .select("id,full_name,account_type,student_id,state,district,school_name,school_level,religious_subject")
        .eq("id", session.user.id)
        .maybeSingle();
      if (!alive) return;
      if (pe) setError(`Tidak dapat membaca profil: ${pe.message}`);
      setProfile(p || { id: session.user.id, full_name: session.user.email, account_type: "student" });
      const [pr, at] = await Promise.all([
        supabase.from("student_progress").select("*").eq("user_id", session.user.id),
        supabase.from("exam_attempts").select("*").eq("user_id", session.user.id).order("attempted_at", { ascending: false }).limit(20)
      ]);
      if (!alive) return;
      if (!pr.error) setProgress(pr.data || []);
      if (!at.error) setAttempts(at.data || []);
      setLoading(false);
    })();
    return () => { alive = false; };
  }, [session?.user?.id]);

  const updateForm = (key, value) => setForm(old => ({ ...old, [key]: value }));
  const getProgress = (lvl, sub) =>
    progress.find(p => p.level_number === lvl && p.subject === sub);
  const selectedSubjects = useMemo(() => {
    const religious = profile?.religious_subject === "Moral" ? "Pendidikan Moral" : "Pendidikan Islam";
    return [...SUBJECTS, religious];
  }, [profile?.religious_subject]);

  const levelUnlocked = (lvl) => {
    if (lvl === 1) return true;
    const required = selectedSubjects;
    return required.every(s => !!getProgress(lvl - 1, s)?.passed);
  };

  async function signIn(e) {
    e.preventDefault();
    setBusy(true); setError(""); setMessage("");
    const { data, error: e1 } = await supabase.auth.signInWithPassword({
      email: form.email.trim(), password: form.password
    });
    setBusy(false);
    if (e1) setError(e1.message);
    else { setSession(data.session); setMessage("Log masuk berjaya."); }
  }

  async function signUp(e) {
    e.preventDefault();
    setBusy(true); setError(""); setMessage("");
    const metadata = {
      full_name: form.full_name.trim(),
      student_id: form.student_id.trim() || null,
      state: form.state,
      district: form.district.trim(),
      school_name: form.school_name.trim(),
      school_level: form.school_level,
      religious_subject: form.religious_subject
    };
    const { data, error: e1 } = await supabase.auth.signUp({
      email: form.email.trim(),
      password: form.password,
      options: { data: metadata }
    });
    setBusy(false);
    if (e1) setError(e1.message);
    else if (data.session) {
      setSession(data.session);
      setMessage("Akaun berjaya didaftarkan.");
    } else {
      setMessage("Pendaftaran diterima. Sila semak e-mel untuk pengesahan sebelum log masuk.");
      setAuthMode("login");
    }
  }

  async function signOut() {
    setBusy(true);
    const { error: e } = await supabase.auth.signOut();
    setBusy(false);
    if (e) setError(e.message);
  }

  function startExam(lvl, sub) {
    const bank = QUESTION_BANK[`${lvl}|${sub}`] || [];
    const unique = [...new Map(bank.map(q => [q[0], q])).values()];
    if (unique.length < EXAM_SIZE) {
      setError(`${sub} — ${LEVELS[lvl - 1]?.label}: bank mempunyai ${unique.length} soalan unik sahaja. Minimum ${EXAM_SIZE} diperlukan. Peperiksaan tidak akan menggandakan soalan.`);
      return;
    }
    const chosen = shuffle(unique).slice(0, EXAM_SIZE);
    setExam({ level: lvl, subject: sub, questions: chosen });
    setAnswers({});
    setError("");
    setPage("exam");
  }

  async function submitExam() {
    if (!exam || !session?.user) return;
    const score = exam.questions.reduce((sum, q, i) => sum + (answers[i] === q[2] ? 1 : 0), 0);
    const passed = score >= PASS_MARK;
    setBusy(true); setError("");
    const attemptPayload = {
      user_id: session.user.id,
      level_number: exam.level,
      subject: exam.subject,
      score,
      total_questions: EXAM_SIZE,
      passed
    };
    const { error: attemptError } = await supabase.from("exam_attempts").insert(attemptPayload);
    if (attemptError) {
      setBusy(false);
      setError(`Keputusan belum dapat disimpan: ${attemptError.message}. Semak polisi RLS untuk exam_attempts.`);
      return;
    }
    const old = getProgress(exam.level, exam.subject);
    const best = Math.max(old?.best_score || 0, score);
    const { error: progressError } = await supabase.from("student_progress").upsert({
      user_id: session.user.id,
      level_number: exam.level,
      subject: exam.subject,
      best_score: best,
      passed: Boolean(old?.passed || passed),
      attempts_count: (old?.attempts_count || 0) + 1,
      updated_at: new Date().toISOString()
    }, { onConflict: "user_id,level_number,subject" });
    setBusy(false);
    if (progressError) {
      setError(`Keputusan peperiksaan disimpan, tetapi kemajuan belum dikemas kini: ${progressError.message}.`);
    }
    setMessage(`Markah: ${score}/${EXAM_SIZE}. ${passed ? "Tahniah, lulus!" : "Belum lulus. Cuba lagi."}`);
    setExam(null);
    setPage("result");
    const [{ data: pr }, { data: at }] = await Promise.all([
      supabase.from("student_progress").select("*").eq("user_id", session.user.id),
      supabase.from("exam_attempts").select("*").eq("user_id", session.user.id).order("attempted_at", { ascending: false }).limit(20)
    ]);
    if (pr) setProgress(pr);
    if (at) setAttempts(at);
  }

  if (loading) return <div className="nxa-loading"><Loader2 className="spin" size={30}/> Memuatkan NAZRIX AI LEARNING…</div>;

  if (!supabase) return <AuthShell><style>{APP_STYLES}</style><div className="nxa-alert error">{error || "Konfigurasi Supabase tidak ditemui."}</div></AuthShell>;

  if (!session) return (
    <AuthShell><style>{APP_STYLES}</style>
      <div className="nxa-auth-card">
        <div className="nxa-brand-mark"><GraduationCap size={30}/></div>
        <p className="eyebrow">MALAYSIA • KSSR & KSSM</p>
        <h1>NAZRIX <span>AI LEARNING</span></h1>
        <p className="muted">Belajar. Bermain. Kuasai setiap tahap.</p>
        <div className="nxa-tabs">
          <button className={authMode === "login" ? "active" : ""} onClick={() => {setAuthMode("login");setError("");setMessage("");}}>Log Masuk</button>
          <button className={authMode === "signup" ? "active" : ""} onClick={() => {setAuthMode("signup");setError("");setMessage("");}}>Daftar Akaun</button>
        </div>
        {error && <div className="nxa-alert error">{error}</div>}
        {message && <div className="nxa-alert success">{message}</div>}
        <form onSubmit={authMode === "login" ? signIn : signUp} className="nxa-form">
          {authMode === "signup" && <>
            <Field label="Nama penuh" icon={<User size={17}/>}><input required value={form.full_name} onChange={e=>updateForm("full_name",e.target.value)} placeholder="Nama seperti di sekolah"/></Field>
            <Field label="ID pelajar (pilihan)" icon={<ClipboardList size={17}/>}><input value={form.student_id} onChange={e=>updateForm("student_id",e.target.value)} placeholder="ID pelajar"/></Field>
            <Field label="Negeri" icon={<MapPin size={17}/>}><select required value={form.state} onChange={e=>updateForm("state",e.target.value)}><option value="">Pilih negeri</option>{STATES.map(s=><option key={s}>{s}</option>)}</select></Field>
            <Field label="Daerah / PPD" icon={<MapPin size={17}/>}><input required value={form.district} onChange={e=>updateForm("district",e.target.value)} placeholder="Daerah / PPD"/></Field>
            <Field label="Nama sekolah" icon={<School size={17}/>}><input required value={form.school_name} onChange={e=>updateForm("school_name",e.target.value)} placeholder="Nama sekolah"/></Field>
            <Field label="Tahap persekolahan" icon={<GraduationCap size={17}/>}><select required value={form.school_level} onChange={e=>updateForm("school_level",e.target.value)}>{LEVELS.map(l=><option key={l.number}>{l.label}</option>)}</select></Field>
            <Field label="Subjek agama" icon={<BookOpen size={17}/>}><select required value={form.religious_subject} onChange={e=>updateForm("religious_subject",e.target.value)}><option value="Islam">Pendidikan Islam</option><option value="Moral">Pendidikan Moral</option></select></Field>
          </>}
          <Field label="E-mel" icon={<Mail size={17}/>}><input type="email" required value={form.email} onChange={e=>updateForm("email",e.target.value)} placeholder="nama@email.com"/></Field>
          <Field label="Kata laluan" icon={<Lock size={17}/>}><input type="password" required minLength={6} value={form.password} onChange={e=>updateForm("password",e.target.value)} placeholder="Minimum 6 aksara"/></Field>
          <button className="nxa-primary" disabled={busy}>{busy ? <Loader2 className="spin" size={18}/> : authMode === "login" ? "Log Masuk" : "Cipta Akaun"} <ChevronRight size={18}/></button>
        </form>
        <p className="nxa-footnote">Akses akaun dilindungi oleh Supabase Authentication. Akaun awam tidak boleh mendaftar sebagai Super Admin.</p>
      </div>
    </AuthShell>
  );

  return (
    <><style>{APP_STYLES}</style><div className="nxa-app">
      <aside className={`nxa-sidebar ${mobileMenu ? "show" : ""}`}>
        <div className="nxa-side-brand"><div className="nxa-brand-mark"><GraduationCap size={25}/></div><div><b>NAZRIX</b><small>AI LEARNING</small></div><button className="mobile-close" onClick={()=>setMobileMenu(false)}><X size={18}/></button></div>
        <div className="nxa-nav-label">MENU UTAMA</div>
        <NavButton icon={<Home size={18}/>} label="Dashboard" active={page==="dashboard"} onClick={()=>{setPage("dashboard");setMobileMenu(false);}}/>
        <NavButton icon={<BookOpen size={18}/>} label="Learn & Play" active={page==="learn"} onClick={()=>{setPage("learn");setMobileMenu(false);}}/>
        <NavButton icon={<Trophy size={18}/>} label="Leaderboard" active={page==="leaderboard"} onClick={()=>{setPage("leaderboard");setMobileMenu(false);}}/>
        <NavButton icon={<BarChart3 size={18}/>} label="Rekod Saya" active={page==="records"||page==="result"} onClick={()=>{setPage("records");setMobileMenu(false);}}/>
        <div className="nxa-side-bottom"><div className="nxa-user-mini"><div className="avatar">{(profile?.full_name||"S").slice(0,1).toUpperCase()}</div><div><b>{profile?.full_name||session.user.email}</b><small>Pelajar</small></div></div><button className="nxa-logout" onClick={signOut}><LogOut size={17}/> Log Keluar</button></div>
      </aside>
      <main className="nxa-main">
        <header className="nxa-topbar"><button className="mobile-menu" onClick={()=>setMobileMenu(true)}><Menu/></button><div><span className="muted">Selamat datang,</span><b> {profile?.full_name || "Pelajar"} 👋</b></div><div className="top-actions"><span className="nxa-chip"><ShieldCheck size={15}/> Malaysia</span><div className="avatar">{(profile?.full_name||"S").slice(0,1).toUpperCase()}</div></div></header>
        <div className="nxa-content">
          {error && <div className="nxa-alert error">{error}<button onClick={()=>setError("")}>Tutup</button></div>}
          {message && <div className="nxa-alert success">{message}<button onClick={()=>setMessage("")}>Tutup</button></div>}
          {page==="dashboard" && <Dashboard profile={profile} progress={progress} attempts={attempts} onLearn={()=>setPage("learn")}/>}
          {page==="learn" && <LearnPage level={level} setLevel={setLevel} subject={subject} setSubject={setSubject} subjects={selectedSubjects} progress={progress} unlocked={levelUnlocked} onStart={startExam}/>}
          {page==="exam" && exam && <ExamPage exam={exam} answers={answers} setAnswers={setAnswers} onSubmit={submitExam} busy={busy} onBack={()=>{setExam(null);setPage("learn");}}/>}
          {page==="result" && <ResultPage attempts={attempts} progress={progress} onRetry={()=>setPage("learn")}/>}
          {page==="records" && <RecordsPage attempts={attempts} progress={progress}/>}
          {page==="leaderboard" && <LeaderboardPage/>}
        </div>
      </main>
    </div></>
  );
}

function AuthShell({children}) { return <div className="nxa-auth-bg"><div className="nxa-auth-wrap">{children}</div></div>; }
function Field({label,icon,children}) { return <label className="nxa-field"><span>{icon}{label}</span>{children}</label>; }
function NavButton({icon,label,active,onClick}) { return <button className={`nxa-nav ${active?"active":""}`} onClick={onClick}>{icon}{label}</button>; }

function Dashboard({profile,progress,attempts,onLearn}) {
  const passed = progress.filter(p=>p.passed).length;
  const avg = attempts.length ? Math.round(attempts.reduce((s,a)=>s+a.score,0)/attempts.length/20*100) : 0;
  return <>
    <section className="nxa-hero"><div><p className="eyebrow"><Sparkles size={14}/> YOUR LEARNING JOURNEY</p><h1>Setiap hari, satu langkah<br/><span>lebih hebat.</span></h1><p>Teruskan usaha dan capai tahap pembelajaran seterusnya.</p><button className="nxa-primary" onClick={onLearn}>Mula Belajar <ChevronRight size={18}/></button></div><div className="hero-art"><div className="hero-orbit"><Brain size={76}/><Star className="star-one"/><Sparkles className="star-two"/></div></div></section>
    <div className="nxa-stat-grid"><Stat icon={<Target/>} label="Subjek lulus" value={passed}/><Stat icon={<ClipboardList/>} label="Jumlah cubaan" value={attempts.length}/><Stat icon={<Award/>} label="Purata markah" value={`${avg}%`}/></div>
    <section className="nxa-panel"><div className="section-heading"><div><p className="eyebrow">PROFIL PEMBELAJAR</p><h2>Maklumat Sekolah</h2></div><span className="nxa-chip"><ShieldCheck size={15}/> Akaun aktif</span></div><div className="profile-grid"><div><small>Nama</small><b>{profile?.full_name||"—"}</b></div><div><small>Sekolah</small><b>{profile?.school_name||"Belum diisi"}</b></div><div><small>Daerah / PPD</small><b>{profile?.district||"—"}</b></div><div><small>Negeri</small><b>{profile?.state||"—"}</b></div><div><small>Tahap</small><b>{profile?.school_level||"Darjah 1"}</b></div><div><small>Kurikulum</small><b>KSSR / KSSM</b></div></div></section>
    <section className="nxa-panel"><div className="section-heading"><div><p className="eyebrow">MULA DI SINI</p><h2>Perjalanan pembelajaran</h2></div></div><div className="nxa-level-strip">{LEVELS.slice(0,6).map(l=><div className="level-pill" key={l.number}><span>{l.number}</span>{l.label}</div>)}</div><p className="muted small">Tahap seterusnya dibuka selepas semua subjek wajib pada tahap sebelumnya lulus.</p></section>
  </>;
}
function Stat({icon,label,value}) { return <div className="nxa-stat"><div className="stat-icon">{icon}</div><div><small>{label}</small><strong>{value}</strong></div></div>; }

function LearnPage({level,setLevel,subject,setSubject,subjects,progress,unlocked,onStart}) {
  const current = LEVELS[level-1];
  const bankCount = (QUESTION_BANK[`${level}|${subject}`]||[]).length;
  const done = progress.filter(p=>p.level_number===level&&p.passed).length;
  return <>
    <div className="page-title"><p className="eyebrow">LEARN & PLAY</p><h1>Pilih tahap pembelajaran</h1><p className="muted">Lulus 16 daripada 20 soalan untuk membuka kemajuan subjek.</p></div>
    <section className="nxa-panel"><h2>Tahap pembelajaran</h2><div className="nxa-level-grid">{LEVELS.map(l=><button key={l.number} disabled={!unlocked(l.number)} className={`level-card ${level===l.number?"selected":""} ${!unlocked(l.number)?"locked":""}`} onClick={()=>setLevel(l.number)}><span className="level-number">{!unlocked(l.number)?<Lock size={16}/>:l.number}</span><b>{l.label}</b><small>{l.curriculum}</small></button>)}</div></section>
    <section className="nxa-panel"><div className="section-heading"><div><p className="eyebrow">{current.label.toUpperCase()}</p><h2>Pilih subjek</h2></div><span className="nxa-chip">{done}/{subjects.length} subjek lulus</span></div><div className="nxa-subject-grid">{subjects.map(s=>{const p=progress.find(x=>x.level_number===level&&x.subject===s);return <button key={s} className={`subject-card ${subject===s?"selected":""}`} onClick={()=>setSubject(s)}><BookOpen size={22}/><b>{s}</b><small>{p?.passed?"Lulus":p?`Markah terbaik ${p.best_score}/20`:"Belum bermula"}</small>{p?.passed&&<CheckCircle2 className="subject-check" size={18}/>}</button>;})}</div><div className="nxa-exam-bar"><div><b>{subject}</b><small>{bankCount} soalan tersedia • Perlu 20 soalan unik untuk peperiksaan</small></div><button className="nxa-primary" onClick={()=>onStart(level,subject)} disabled={bankCount<20}><Play size={17}/> Mula penilaian</button></div>{bankCount<20&&<p className="nxa-warning">Bank soalan belum lengkap. Penilaian dikunci supaya soalan tidak diulang untuk cukupkan 20.</p>}</section>
  </>;
}
function ExamPage({exam,answers,setAnswers,onSubmit,busy,onBack}) {
  const completed = Object.keys(answers).length;
  return <><div className="page-title"><button className="nxa-back" onClick={onBack}><ArrowLeft size={16}/> Kembali</button><p className="eyebrow">PENILAIAN • {LEVELS[exam.level-1].label}</p><h1>{exam.subject}</h1><p className="muted">{completed}/{EXAM_SIZE} soalan dijawab</p></div><div className="nxa-progress"><span style={{width:`${completed/EXAM_SIZE*100}%`}}/></div>{exam.questions.map((q,i)=><section className="nxa-question" key={`${i}-${q[0]}`}><div className="question-top"><span>SOALAN {i+1}</span><small>{i+1} / {EXAM_SIZE}</small></div><h3>{q[0]}</h3><div className="answer-grid">{q[1].map((option,j)=><button key={j} className={answers[i]===j?"chosen":""} onClick={()=>setAnswers(a=>({...a,[i]:j}))}><span>{String.fromCharCode(65+j)}</span>{option}</button>)}</div></section>)}<button className="nxa-primary submit-exam" disabled={completed!==EXAM_SIZE||busy} onClick={onSubmit}>{busy?<Loader2 className="spin"/>:<CheckCircle2/>} Hantar jawapan</button></>;
}
function ResultPage({attempts,progress,onRetry}) { const last=attempts[0]; return <section className="nxa-panel result-panel"><div className="result-icon"><Trophy size={42}/></div><p className="eyebrow">KEPUTUSAN TERKINI</p><h1>{last?`${last.score}/20`:"Belum ada keputusan"}</h1><h2>{last?.passed?"Tahniah, anda lulus!":"Teruskan usaha!"}</h2><p className="muted">{last?.passed?"Anda mencapai sekurang-kurangnya 80%.":"Anda perlukan sekurang-kurangnya 16/20 untuk lulus."}</p><button className="nxa-primary" onClick={onRetry}><RefreshCw size={17}/> Kembali belajar</button></section>; }
function RecordsPage({attempts,progress}) { return <><div className="page-title"><p className="eyebrow">PRESTASI</p><h1>Rekod pembelajaran</h1></div><section className="nxa-panel"><h2>Kemajuan subjek</h2>{progress.length===0?<p className="muted">Belum ada rekod kemajuan.</p>:progress.map(p=><div className="record-row" key={`${p.level_number}-${p.subject}`}><div><b>{LEVELS[p.level_number-1]?.label} • {p.subject}</b><small>{p.attempts_count} cubaan</small></div><strong>{p.best_score}/20 {p.passed?"✓":" "}</strong></div>)}</section><section className="nxa-panel"><h2>Sejarah penilaian</h2>{attempts.length===0?<p className="muted">Belum ada peperiksaan.</p>:attempts.map(a=><div className="record-row" key={a.id}><div><b>{LEVELS[a.level_number-1]?.label} • {a.subject}</b><small>{new Date(a.attempted_at).toLocaleString("ms-MY")}</small></div><strong>{a.score}/20</strong></div>)}</section></>; }
function LeaderboardPage() { return <section className="nxa-panel empty-state"><Trophy size={44}/><h2>Leaderboard akan datang</h2><p className="muted">Kedudukan bulanan, suku tahunan dan tahunan akan diaktifkan selepas sistem markah dan pengesahan data disiapkan.</p></section>; }

createRoot(document.getElementById("root")).render(<App/>);
