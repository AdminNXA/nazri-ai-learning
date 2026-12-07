const subjects = [
  ["Mathematics","➗","Numbers, operations, problem solving"],
  ["Bahasa Melayu","文","Reading, writing and grammar"],
  ["English","A","Reading, writing and communication"],
  ["Science","⚛","Explore science and discovery"],
  ["Sejarah","⌛","Malaysia and world history"],
  ["Pendidikan Islam","☾","Islamic education and values"],
  ["Pendidikan Moral","◇","Values and character"],
  ["RBT / ASK","⌘","Design, technology and computing"],
  ["Geografi","⌖","Places, people and environment"],
  ["Additional Mathematics","∑","Advanced mathematical thinking"],
  ["Physics","⚡","Matter, energy and motion"],
  ["Chemistry","⚗","Elements, reactions and materials"],
  ["Biology","♧","Life and living systems"]
];
const states=["Johor","Kedah","Kelantan","Melaka","Negeri Sembilan","Pahang","Perak","Perlis","Pulau Pinang","Sabah","Sarawak","Selangor","Terengganu","W.P. Kuala Lumpur","W.P. Labuan","W.P. Putrajaya"];
const demoRanks=[["Aiman","1,250"],["Sara","1,120"],["Danish","980"],["Alya","870"],["Hana","760"]];
const $=id=>document.getElementById(id);
$("subject-grid").innerHTML=subjects.map(s=>`<article class="subject-card"><div class="subject-icon">${s[1]}</div><h3>${s[0]}</h3><p>${s[2]}</p></article>`).join("");
$("tutor-subject").innerHTML=subjects.map(s=>`<option>${s[0]}</option>`).join("");
$("state").innerHTML='<option value="">Select state</option>'+states.map(s=>`<option>${s}</option>`).join("");
let period="monthly";
function renderRanks(){ $("ranking-list").innerHTML=demoRanks.map((r,i)=>`<div class="rank-row"><div class="rank-left"><span class="rank-number">${["🥇","🥈","🥉",4,5][i]}</span><b>${r[0]}</b></div><span class="rank-xp">${r[1]} XP</span></div>`).join(""); }
renderRanks();
document.querySelectorAll("[data-period]").forEach(b=>b.addEventListener("click",()=>{document.querySelectorAll("[data-period]").forEach(x=>x.classList.remove("active"));b.classList.add("active");period=b.dataset.period;renderRanks();}));
$("ask-tutor").addEventListener("click",()=>{const q=$("tutor-question").value.trim();if(!q){$("tutor-answer").textContent="Please type a question first.";return;}const lang=$("tutor-language").value;$("tutor-answer").textContent=lang==="English"?"Thanks for your question. The live AI Tutor will be connected in the next development phase. For now, this is a demonstration interface.":"Terima kasih atas soalan anda. AI Tutor sebenar akan disambungkan dalam fasa pembangunan seterusnya. Buat masa ini, ini ialah paparan demonstrasi.";});
$("profile-form").addEventListener("submit",e=>{e.preventDefault();$("welcome").textContent="Welcome, "+$("full-name").value.split(" ")[0];alert("Demo profile saved in this page only. Real registration will be enabled after Supabase setup.");});
$("open-register").addEventListener("click",()=>$("profile").scrollIntoView({behavior:"smooth"}));
