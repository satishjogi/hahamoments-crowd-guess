import {useEffect,useState} from "react";
import {ensureGuestSession} from "./lib/guest-session";
import {AnimatePresence,motion} from "framer-motion";
import {ArrowLeft,ArrowRight,Check,ChevronRight,Flame,Home,Share2,Sparkles,Trophy,Users} from "lucide-react";
type Screen="home"|"question"|"reveal"|"results";
const qs=[
{q:"Which sounds best for a slow morning?",a:["Coffee & a book","A long brunch"],icons:["☕","🥐"],p:[64,36],win:0},
{q:"For a weekend escape, what would you pick?",a:["A cosy mountain stay","A lively city break"],icons:["🏔️","🌃"],p:[43,57],win:1},
{q:"Your ideal movie-night snack?",a:["Classic popcorn","Chocolate treats"],icons:["🍿","🍫"],p:[71,29],win:0},
{q:"Which superpower would you borrow?",a:["The power to fly","Pause time"],icons:["🪽","⌛"],p:[58,42],win:0},
{q:"What makes a trip memorable?",a:["The people you meet","The places you discover"],icons:["🧑‍🤝‍🧑","🗺️"],p:[62,38],win:0}
];
function Mascot({small=false}:{small?:boolean}){return <div className={"mascot "+(small?"small":"")} aria-label="Hahamoments robot mascot" role="img"><div className="antenna"/><div className="head"><div className="face"><i/><i/></div></div><div className="body"/><div className="scarf"/></div>}
function Orb(){return <div className="orb"><div className="ring r1"/><div className="ring r2"/><div className="core"><i/><i/><i/></div></div>}
function World(){return <div className="world" aria-hidden="true"><div className="stars">✦　 ·　 ✧　　 ·　 ✦　　 ·　 ✧</div><div className="isle one"/><div className="isle two"/><div className="isle three"/></div>}
export default function App(){
const [screen,setScreen]=useState<Screen>("home");const [n,setN]=useState(0);const [pick,setPick]=useState<number|null>(null);const [answers,setAnswers]=useState<number[]>([]);
const [guestStatus,setGuestStatus]=useState<"connecting"|"ready"|"demo"|"error">("connecting");
useEffect(()=>{let active=true;ensureGuestSession().then(status=>{if(active)setGuestStatus(status==="ready"?"ready":"demo")}).catch(()=>{if(active)setGuestStatus("error")});return()=>{active=false}},[]);
const q=qs[n];const score=answers.reduce((s,a,i)=>s+(a===qs[i].win?1:0),0);
function start(){setN(0);setPick(null);setAnswers([]);setScreen("question")}
function reveal(){if(pick===null)return;setAnswers(a=>[...a.slice(0,n),pick]);setScreen("reveal")}
function next(){if(n===4){setScreen("results")}else{setN(v=>v+1);setPick(null);setScreen("question")}}
return <main className="app"><World/><header><button className="brand" onClick={()=>setScreen("home")}><span className="brand-icon"><Sparkles size={17}/></span>hahamoments<span className="dot">.</span></button><span className="guest"><i/> {guestStatus==="connecting"?"Connecting…":guestStatus==="ready"?"Guest player":guestStatus==="demo"?"Demo mode":"Guest session unavailable"}</span></header>
<AnimatePresence mode="wait">
{screen==="home"&&<motion.section className="screen home" key="home" initial={{opacity:0,y:15}} animate={{opacity:1,y:0}} exit={{opacity:0}}>
<div className="copy"><div className="eyebrow">THE DAILY CROWD CHALLENGE</div><h1>What does<br/><em>the crowd</em><br/>think?</h1><p>Five quick questions. One crowd to read. How well can you predict what everyone else is thinking?</p><button className="primary" onClick={start}>Play today’s challenge <ChevronRight size={18}/></button><div className="stats"><span><b>05</b> Questions</span><span><b>~2 min</b> To play</span><span><b>100%</b> Instinct</span></div></div>
<div className="hero-art"><div className="orb-hero"><Orb/></div><div className="mascot-wrap"><div className="glow"/></div><Mascot/><div className="note">TODAY’S CHALLENGE<strong>Ready when you are</strong></div><div className="island-label">A LITTLE CURIOSITY GOES A LONG WAY</div></div>
</motion.section>}
{screen==="question"&&<motion.section className="screen game" key={"q"+n} initial={{opacity:0,x:15}} animate={{opacity:1,x:0}} exit={{opacity:0}}>
<div className="gamebar"><button className="back" onClick={()=>setScreen("home")}><ArrowLeft size={16}/> Exit</button><span>QUESTION <b>0{n+1}</b> / 05</span><div className="dots">{qs.map((_,i)=><i className={i<=n?"active":""} key={i}/>)}</div></div>
<div className="question-layout"><div className="question-copy"><div className="eyebrow">MAKE YOUR PREDICTION</div><h2>{q.q}</h2><p>There’s no right answer. Predict what most people would pick.</p><small>✧ Pick the answer you think will be most popular.</small></div>
<div className="answers">{q.a.map((a,i)=><button key={a} className={"answer "+(pick===i?"chosen":"")} onClick={()=>setPick(i)} aria-pressed={pick===i}><span className="number">0{i+1}</span><span className="emoji">{q.icons[i]}</span><b>{a}</b><small>{i===0?"Go with your instinct":"Imagine what others would choose"}</small>{pick===i&&<span className="tick"><Check size={15}/></span>}</button>)}<button className="primary lock" disabled={pick===null} onClick={reveal}>Lock in answer <ArrowRight size={17}/></button></div></div>
<div className="mascot-hint"><Mascot small/> Hmm… what will everyone pick?</div>
</motion.section>}
{screen==="reveal"&&<motion.section className="screen reveal" key="reveal" initial={{opacity:0,scale:.98}} animate={{opacity:1,scale:1}} exit={{opacity:0}}>
<div className="eyebrow center">THE CROWD HAS SPOKEN</div><h2>Here’s what <em>everyone</em> thinks.</h2><p className="demo-note">Demo crowd percentages — not live player data.</p>
<div className="reveal-panel"><div className="reveal-orb"><Orb/></div><div className="bars">{q.a.map((a,i)=><div className="bar-row" key={a}><div className="bar-label"><span>{q.icons[i]} &nbsp;{a}</span><b>{q.p[i]}%</b></div><div className="track"><motion.div className={"fill f"+i} initial={{width:0}} animate={{width:q.p[i]+"%"}} transition={{duration:.8}}/></div>{q.win===i&&<small>✦ THE CROWD’S PICK</small>}</div>)}<div className="feedback"><b>{pick===q.win?"You read the crowd!":"A surprise from the crowd!"}</b><span>You picked {q.a[pick??0]}. The crowd picked {q.a[q.win]}.</span></div></div></div>
<div className="reveal-footer"><span>QUESTION {n+1} COMPLETE</span><button className="primary" onClick={next}>{n===4?"See my results":"Next question"} <ArrowRight size={17}/></button></div>
</motion.section>}
{screen==="results"&&<motion.section className="screen results" key="results" initial={{opacity:0,y:15}} animate={{opacity:1,y:0}} exit={{opacity:0}}>
<div className="trophy"><Trophy size={23}/></div><div className="eyebrow center">DAILY CHALLENGE COMPLETE</div><h2>You’ve got a feel<br/>for the <em>crowd.</em></h2><p>Every answer is a little window into how people think.</p>
<div className="result-grid"><div className="result-card featured"><small>YOUR PREDICTION SCORE</small><b>{score}<i>/ 5</i></b><span>Crowd picks predicted</span></div><div className="result-card"><Flame/><small>DAILY STREAK</small><b>1 <i>day</i></b><span>A new habit starts here</span></div><div className="result-card"><Users/><small>CROWD RANK</small><b>—</b><span>Shown when sample is large enough</span></div></div>
<div className="result-note"><Mascot small/><span><b>Nice playing!</b> {guestStatus==="ready"?"Your guest identity is ready. Game progress saving is the next step.":"This is currently a local demo. Your progress isn’t saved yet."}</span></div><div className="result-actions"><button className="primary" onClick={start}>Play again <ArrowRight size={17}/></button><button className="secondary" onClick={()=>navigator.clipboard?.writeText("I just played Hahamoments — what does the crowd think?").then(()=>alert("Invite text copied!")).catch(()=>alert("Copy unavailable."))}><Share2 size={16}/> Share</button></div><button className="home-link" onClick={()=>setScreen("home")}><Home size={14}/> Back to Hahamoments</button>
</motion.section>}
</AnimatePresence><footer><span>HAHAMOMENTS © 2026</span><span>WHAT DOES THE CROWD THINK?</span></footer></main>
}