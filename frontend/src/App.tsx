import { useCallback, useEffect, useState } from "react";
import { AnimatePresence, motion } from "framer-motion";
import {
  ArrowLeft,
  ArrowRight,
  Check,
  ChevronRight,
  Flame,
  Home,
  Share2,
  Sparkles,
  Trophy,
  Users,
} from "lucide-react";
import { ensureGuestSession } from "./lib/guest-session";
import { fetchDailyChallenge, type DailyChallenge } from "./lib/daily-challenge";

type Screen = "home" | "question" | "reveal" | "results";
type GuestStatus = "connecting" | "ready" | "demo" | "error";
type ChallengeStatus = "loading" | "ready" | "missing" | "error";

const optionIcons = ["✦", "✧"];

function Mascot({ small = false }: { small?: boolean }) {
  return (
    <div className={"mascot " + (small ? "small" : "")} aria-label="Hahamoments robot mascot" role="img">
      <div className="antenna" />
      <div className="head"><div className="face"><i /><i /></div></div>
      <div className="body" />
      <div className="scarf" />
    </div>
  );
}

function Orb() {
  return <div className="orb"><div className="ring r1" /><div className="ring r2" /><div className="core"><i /><i /><i /></div></div>;
}

function World() {
  return <div className="world" aria-hidden="true"><div className="stars">✦　 ·　 ✧　　 ·　 ✦　　 ·　 ✧</div><div className="isle one" /><div className="isle two" /><div className="isle three" /></div>;
}

export default function App() {
  const [screen, setScreen] = useState<Screen>("home");
  const [questionIndex, setQuestionIndex] = useState(0);
  const [pick, setPick] = useState<number | null>(null);
  const [answers, setAnswers] = useState<number[]>([]);
  const [guestStatus, setGuestStatus] = useState<GuestStatus>("connecting");
  const [challengeStatus, setChallengeStatus] = useState<ChallengeStatus>("loading");
  const [challenge, setChallenge] = useState<DailyChallenge | null>(null);

  const loadChallenge = useCallback(async () => {
    setChallengeStatus("loading");
    try {
      const result = await fetchDailyChallenge();
      setChallenge(result);
      setChallengeStatus(result ? "ready" : "missing");
    } catch (error) {
      console.error("Unable to load today's Hahamoments challenge:", error);
      setChallenge(null);
      setChallengeStatus("error");
    }
  }, []);

  useEffect(() => {
    let active = true;
    ensureGuestSession()
      .then(async (status) => {
        if (!active) return;
        setGuestStatus(status === "ready" ? "ready" : "demo");
        if (status === "ready") await loadChallenge();
        else setChallengeStatus("error");
      })
      .catch((error: unknown) => {
        console.error("Guest session could not be started:", error);
        if (active) {
          setGuestStatus("error");
          setChallengeStatus("error");
        }
      });
    return () => { active = false; };
  }, [loadChallenge]);

  const questions = challenge?.questions ?? [];
  const question = questions[questionIndex];

  function start() {
    if (!challenge || challengeStatus !== "ready") return;
    setQuestionIndex(0);
    setPick(null);
    setAnswers([]);
    setScreen("question");
  }

  function reveal() {
    if (pick === null) return;
    setAnswers((current) => [...current.slice(0, questionIndex), pick]);
    setScreen("reveal");
  }

  function next() {
    if (!challenge) return;
    if (questionIndex === questions.length - 1) {
      setScreen("results");
    } else {
      setQuestionIndex((current) => current + 1);
      setPick(null);
      setScreen("question");
    }
  }

  const guestLabel =
    guestStatus === "connecting" ? "Connecting…" :
    guestStatus === "ready" ? "Guest player" :
    guestStatus === "demo" ? "Demo mode" : "Guest session unavailable";

  const challengeMessage =
    challengeStatus === "loading" ? "Preparing today’s challenge…" :
    challengeStatus === "missing" ? "Today’s challenge hasn’t been published yet. Check back shortly." :
    challengeStatus === "error" ? "We couldn’t load today’s challenge. Please try again." :
    "Five fresh questions are ready. Your predictions are not saved yet.";

  return (
    <main className="app">
      <World />
      <header>
        <button className="brand" onClick={() => setScreen("home")}>
          <span className="brand-icon"><Sparkles size={17} /></span>hahamoments<span className="dot">.</span>
        </button>
        <span className="guest"><i /> {guestLabel}</span>
      </header>

      <AnimatePresence mode="wait">
        {screen === "home" && (
          <motion.section className="screen home" key="home" initial={{ opacity: 0, y: 15 }} animate={{ opacity: 1, y: 0 }} exit={{ opacity: 0 }}>
            <div className="copy">
              <div className="eyebrow">THE DAILY CROWD CHALLENGE</div>
              <h1>What does<br /><em>the crowd</em><br />think?</h1>
              <p>Five quick questions. One crowd to read. How well can you predict what everyone else is thinking?</p>
              <button className="primary" onClick={start} disabled={challengeStatus !== "ready"}>
                {challengeStatus === "ready" ? "Play today’s challenge" : "Challenge coming up"} <ChevronRight size={18} />
              </button>
              <p className="demo-note" role="status">{challengeMessage}</p>
              {challengeStatus === "error" && <button className="secondary" onClick={loadChallenge}>Try again</button>}
              <div className="stats"><span><b>05</b> Questions</span><span><b>~2 min</b> To play</span><span><b>100%</b> Instinct</span></div>
            </div>
            <div className="hero-art">
              <div className="orb-hero"><Orb /></div>
              <div className="mascot-wrap"><div className="glow" /></div>
              <Mascot />
              <div className="note">TODAY’S CHALLENGE<strong>{challengeStatus === "ready" ? "Ready when you are" : "A new day, a new crowd"}</strong></div>
              <div className="island-label">A LITTLE CURIOSITY GOES A LONG WAY</div>
            </div>
          </motion.section>
        )}

        {screen === "question" && question && (
          <motion.section className="screen game" key={"q" + questionIndex} initial={{ opacity: 0, x: 15 }} animate={{ opacity: 1, x: 0 }} exit={{ opacity: 0 }}>
            <div className="gamebar">
              <button className="back" onClick={() => setScreen("home")}><ArrowLeft size={16} /> Exit</button>
              <span>QUESTION <b>0{questionIndex + 1}</b> / 05</span>
              <div className="dots">{questions.map((item, index) => <i className={index <= questionIndex ? "active" : ""} key={item.id} />)}</div>
            </div>
            <div className="question-layout">
              <div className="question-copy">
                <div className="eyebrow">{question.category.toUpperCase()}</div>
                <h2>{question.prompt}</h2>
                <p>There’s no right answer. Predict what most people would pick.</p>
                <small>✧ Pick the answer you think will be most popular.</small>
              </div>
              <div className="answers">
                {question.options.map((option, index) => (
                  <button key={option} className={"answer " + (pick === index ? "chosen" : "")} onClick={() => setPick(index)} aria-pressed={pick === index}>
                    <span className="number">0{index + 1}</span>
                    <span className="emoji">{optionIcons[index]}</span>
                    <b>{option}</b>
                    <small>{index === 0 ? "Go with your instinct" : "Imagine what others would choose"}</small>
                    {pick === index && <span className="tick"><Check size={15} /></span>}
                  </button>
                ))}
                <button className="primary lock" disabled={pick === null} onClick={reveal}>Lock in answer <ArrowRight size={17} /></button>
              </div>
            </div>
            <div className="mascot-hint"><Mascot small /> Hmm… what will everyone pick?</div>
          </motion.section>
        )}

        {screen === "reveal" && question && (
          <motion.section className="screen reveal" key="reveal" initial={{ opacity: 0, scale: 0.98 }} animate={{ opacity: 1, scale: 1 }} exit={{ opacity: 0 }}>
            <div className="eyebrow center">YOUR PREDICTION</div>
            <h2>You chose <em>{question.options[answers[questionIndex] ?? pick ?? 0]}</em>.</h2>
            <p className="demo-note">Live crowd results will appear here once enough players have answered. Your answer is currently held in this session only; it has not been saved.</p>
            <div className="reveal-panel">
              <div className="reveal-orb"><Orb /></div>
              <div className="bars">
                <div className="feedback">
                  <b>Good prediction!</b>
                  <span>The crowd distribution is not available yet. We’ll reveal it when real responses have been collected.</span>
                </div>
              </div>
            </div>
            <div className="reveal-footer">
              <span>QUESTION {questionIndex + 1} COMPLETE</span>
              <button className="primary" onClick={next}>{questionIndex === 4 ? "See my results" : "Next question"} <ArrowRight size={17} /></button>
            </div>
          </motion.section>
        )}

        {screen === "results" && (
          <motion.section className="screen results" key="results" initial={{ opacity: 0, y: 15 }} animate={{ opacity: 1, y: 0 }} exit={{ opacity: 0 }}>
            <div className="trophy"><Trophy size={23} /></div>
            <div className="eyebrow center">DAILY CHALLENGE COMPLETE</div>
            <h2>You’ve explored<br />the <em>crowd.</em></h2>
            <p>You completed all five questions. Real scoring arrives with saved answers and live crowd data.</p>
            <div className="result-grid">
              <div className="result-card featured"><small>YOUR PREDICTION SCORE</small><b>—</b><span>Scoring is not active yet</span></div>
              <div className="result-card"><Flame /><small>DAILY STREAK</small><b>—</b><span>Starts when progress is saved</span></div>
              <div className="result-card"><Users /><small>CROWD RANK</small><b>—</b><span>Only shown with a reliable sample</span></div>
            </div>
            <div className="result-note"><Mascot small /><span><b>Nice playing!</b> Your guest identity is active, but these predictions have not been saved to your account yet.</span></div>
            <div className="result-actions">
              <button className="primary" onClick={start}>Play again <ArrowRight size={17} /></button>
              <button className="secondary" onClick={() => navigator.clipboard?.writeText("I just played Hahamoments — what does the crowd think?").then(() => alert("Invite text copied!")).catch(() => alert("Copy unavailable."))}><Share2 size={16} /> Share</button>
            </div>
            <button className="home-link" onClick={() => setScreen("home")}><Home size={14} /> Back to Hahamoments</button>
          </motion.section>
        )}
      </AnimatePresence>
      <footer><span>HAHAMOMENTS © 2026</span><span>WHAT DOES THE CROWD THINK?</span></footer>
    </main>
  );
}
