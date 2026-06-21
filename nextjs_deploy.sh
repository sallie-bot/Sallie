<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>Calo Learning Platform</title>
<link rel="preconnect" href="https://fonts.googleapis.com"/>
<link href="https://fonts.googleapis.com/css2?family=Lato:wght@300;400;700;900&display=swap" rel="stylesheet"/>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
<script src="https://cdnjs.cloudflare.com/ajax/libs/react/18.2.0/umd/react.production.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/react-dom/18.2.0/umd/react-dom.production.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/babel-standalone/7.23.5/babel.min.js"></script>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Lato',sans-serif;background:#f5f5f5;color:#4a4a4a}
:root{
  --g:#00C07F;--g-soft:#e6faf3;--g-border:#b2e8cc;
  --danger:#ef4444;--warn:#f59e0b;--info:#3b82f6;
  --bg:#ffffff;--bg2:#f5f5f5;--border:#e5e7eb;
  --text:#4a4a4a;--text2:#6b7280;--text3:#9ca3af;
  --radius:10px;
}
button{font-family:'Lato',sans-serif;cursor:pointer}
select,input{font-family:'Lato',sans-serif}
::-webkit-scrollbar{width:4px;height:4px}
::-webkit-scrollbar-track{background:transparent}
::-webkit-scrollbar-thumb{background:#d1d5db;border-radius:4px}
</style>
</head>
<body>
<div id="root"></div>
<script type="text/babel">
const {useState,useEffect,useRef} = React;

// ── BRAND & CONSTANTS ──────────────────────────────────────────────
const G="#00C07F",GS="#e6faf3",GB="#b2e8cc",DANGER="#ef4444",WARN="#f59e0b",INFO="#3b82f6";

const REGIONS=["All MPs","Riyadh","Jeddah","Bahrain","Kuwait","Qatar","UAE","Oman"];
const ROLES=["Super Admin","Global Admin","Coordinator","Trainer","Quality","HR Officer","Learner"];

const KPI=[
  {label:"Active trainees",value:"1,248",delta:"+12%",icon:"fa-users",color:INFO},
  {label:"Sessions this month",value:"84",delta:"+6",icon:"fa-calendar-days",color:"#8b5cf6"},
  {label:"Avg exam score",value:"76%",delta:"+3pts",icon:"fa-pencil",color:WARN},
  {label:"Pass rate",value:"88%",delta:"+5%",icon:"fa-circle-check",color:G},
  {label:"Completion rate",value:"91%",delta:"+2%",icon:"fa-chart-bar",color:INFO},
  {label:"Avg trainer rating",value:"4.3/5",delta:"↑0.2",icon:"fa-star",color:WARN},
];

const SESSIONS=[
  {id:1,title:"Food Safety Management",trainer:"Ahmed K.",dept:"Kitchen",region:"KSA",date:"Jun 22",type:"Classroom",ttype:"Blanket",status:"scheduled"},
  {id:2,title:"Pest Control Awareness",trainer:"Sara M.",dept:"Operations",region:"UAE",date:"Jun 23",type:"OJT",ttype:"OJT",status:"scheduled"},
  {id:3,title:"Customer Service SOP",trainer:"Lina H.",dept:"Front of House",region:"Kuwait",date:"Jun 24",type:"Classroom",ttype:"Targeted",status:"pending"},
  {id:4,title:"Brand Standards Q2",trainer:"Noor A.",dept:"All",region:"Bahrain",date:"Jun 25",type:"Classroom",ttype:"New Meal",status:"scheduled"},
  {id:5,title:"Cold Chain Compliance",trainer:"Faisal R.",dept:"Logistics",region:"Qatar",date:"Jun 26",type:"OJT",ttype:"OJT",status:"draft"},
  {id:6,title:"Knife Safety & Hygiene",trainer:"Ahmad T.",dept:"Kitchen",region:"Riyadh",date:"Jun 27",type:"Classroom",ttype:"Blanket",status:"completed"},
];

const COURSES=[
  {id:1,title:"Food Safety Management System",dept:"Kitchen",modules:8,enrolled:312,completion:88,rating:4.5,badge:"🏅",pass_rate:82},
  {id:2,title:"Customer Experience Standards",dept:"Front of House",modules:6,enrolled:204,completion:72,rating:4.2,badge:"⭐",prereq:"Food Safety",pass_rate:74},
  {id:3,title:"Brand & Operations Handbook",dept:"All",modules:12,enrolled:540,completion:65,rating:4.0,badge:"📘",pass_rate:70},
  {id:4,title:"Pest Control & Hygiene",dept:"Operations",modules:4,enrolled:178,completion:93,rating:4.7,badge:"🏅",pass_rate:90},
  {id:5,title:"Cold Chain & Logistics",dept:"Logistics",modules:5,enrolled:89,completion:58,rating:3.8,badge:"📘",pass_rate:65},
  {id:6,title:"New Hire Onboarding",dept:"All",modules:10,enrolled:124,completion:81,rating:4.4,badge:"⭐",pass_rate:88},
];

const LEARNERS=[
  {id:1,name:"Mohammed Al-Rashid",region:"KSA",dept:"Kitchen",progress:92,score:84,streak:7,points:1240,rank:2,status:"active",cert:true},
  {id:2,name:"Fatima Al-Zahra",region:"UAE",dept:"Front of House",progress:76,score:78,streak:3,points:890,rank:5,status:"active",cert:false},
  {id:3,name:"Khalid Ibrahim",region:"Kuwait",dept:"Operations",progress:45,score:61,streak:0,points:420,rank:12,status:"at-risk",cert:false},
  {id:4,name:"Nadia Yousef",region:"Bahrain",dept:"Logistics",progress:100,score:91,streak:14,points:1580,rank:1,status:"completed",cert:true},
  {id:5,name:"Omar Hassan",region:"Qatar",dept:"Kitchen",progress:63,score:72,streak:2,points:680,rank:8,status:"active",cert:false},
  {id:6,name:"Layla Mahmoud",region:"KSA",dept:"All",progress:88,score:80,streak:5,points:1050,rank:3,status:"active",cert:true},
];

const QS=[
  {q:"What is the minimum safe temperature for cold storage?",opts:["0°C","4°C","8°C","12°C"],ans:1},
  {q:"How often should hand hygiene be performed during food prep?",opts:["Every 30 min","Before and after each task","Once per shift","Only when visible dirt"],ans:1},
  {q:"What does FIFO stand for?",opts:["First In First Out","Fresh Items For Ops","Food Inspection Form","First Inventory For Ops"],ans:0},
  {q:"What is the food danger zone temperature range?",opts:["0–4°C","5–60°C","60–100°C","Below 0°C"],ans:1},
  {q:"Which PPE is mandatory in a kitchen?",opts:["Safety goggles","Hair net + gloves","Hard hat","None"],ans:1},
];

const CERTS=[
  {id:1,name:"Nadia Yousef",course:"Food Safety Management",issued:"Jun 10",expires:"Jun 2027",status:"valid"},
  {id:2,name:"Mohammed Al-Rashid",course:"Cold Chain & Logistics",issued:"Jun 15",expires:"Jun 2027",status:"valid"},
  {id:3,name:"Sara M.",course:"Pest Control Awareness",issued:"Mar 1",expires:"Aug 2026",status:"expiring"},
  {id:4,name:"Layla Mahmoud",course:"Brand Standards",issued:"Jan 5",expires:"Jan 2027",status:"valid"},
];

const NOTIFS=[
  {id:1,type:"reminder",msg:"Food Safety session with Ahmed K. starts tomorrow at 9AM",time:"2h ago",read:false},
  {id:2,type:"completion",msg:"Nadia Yousef completed 'Cold Chain & Logistics' — score 91%",time:"4h ago",read:false},
  {id:3,type:"alert",msg:"Khalid Ibrahim is at risk — 45% progress, 0 day streak",time:"6h ago",read:true},
  {id:4,type:"report",msg:"May 2026 monthly report sent to all MP Slack channels ✅",time:"1d ago",read:true},
];

const LP=[
  {id:1,title:"New Hire Onboarding",status:"completed",score:88,unlocked:true},
  {id:2,title:"Food Safety Management",status:"completed",score:84,unlocked:true},
  {id:3,title:"Brand & Operations Handbook",status:"in-progress",progress:62,unlocked:true},
  {id:4,title:"Customer Experience Standards",status:"locked",unlocked:false,prereq:"Brand & Operations Handbook"},
  {id:5,title:"Advanced Quality Assurance",status:"locked",unlocked:false,prereq:"Customer Experience Standards"},
];

// ── STATUS MAPS ──
const SC={scheduled:"#10b981",pending:WARN,draft:"#94a3b8",active:INFO,"at-risk":DANGER,completed:G,valid:G,expiring:WARN,"in-progress":INFO,locked:"#94a3b8"};
const SB={scheduled:"#ecfdf5",pending:"#fffbeb",draft:"#f8fafc",active:"#eff6ff","at-risk":"#fef2f2",completed:"#ecfdf5",valid:"#ecfdf5",expiring:"#fffbeb","in-progress":"#eff6ff",locked:"#f8fafc"};

// ── UI ATOMS ──
function Badge({s,label}){
  return <span style={{fontSize:11,fontWeight:700,padding:"2px 9px",borderRadius:20,background:SB[s]||"#f1f5f9",color:SC[s]||"#64748b",whiteSpace:"nowrap"}}>{label||s}</span>;
}
function Bar({val,color=G}){
  const p=Math.min(100,val);
  const c=color==="auto"?(p>80?G:p>55?WARN:DANGER):color;
  return <div style={{height:6,borderRadius:3,background:"#e5e7eb",overflow:"hidden"}}><div style={{height:"100%",width:`${p}%`,background:c,borderRadius:3,transition:"width .4s"}}/></div>;
}
function Card({children,style={}}){
  return <div style={{border:"1px solid #e5e7eb",borderRadius:12,padding:16,background:"#fff",...style}}>{children}</div>;
}
function Btn({children,variant="ghost",onClick,style={}}){
  const base={padding:"7px 14px",borderRadius:8,fontSize:13,fontWeight:700,cursor:"pointer",border:"none",display:"inline-flex",alignItems:"center",gap:4};
  const v=variant==="primary"?{background:G,color:"#fff"}:variant==="outline"?{background:GS,color:G,border:`1px solid ${GB}`}:{background:"#f9fafb",color:"#6b7280",border:"1px solid #e5e7eb"};
  return <button onClick={onClick} style={{...base,...v,...style}}>{children}</button>;
}
function SectionHead({title,subtitle,children}){
  return <div style={{display:"flex",justifyContent:"space-between",alignItems:"flex-start",marginBottom:20,flexWrap:"wrap",gap:8}}>
    <div><h2 style={{fontSize:20,fontWeight:900,color:"#1f2937",margin:0}}>{title}</h2>{subtitle&&<p style={{fontSize:13,color:"#6b7280",margin:"3px 0 0"}}>{subtitle}</p>}</div>
    <div style={{display:"flex",gap:8,flexWrap:"wrap"}}>{children}</div>
  </div>;
}

// ── DASHBOARD ──
function Dashboard({role,region}){
  return <div>
    <SectionHead title={`Good morning 👋`} subtitle={`June 2026 · ${region} · ${role}`}>
      <Btn><i className="fa-solid fa-file-export"/> Export PDF</Btn>
      <Btn variant="primary"><i className="fa-solid fa-plus"/> New session</Btn>
    </SectionHead>

    <div style={{display:"grid",gridTemplateColumns:"repeat(auto-fill,minmax(170px,1fr))",gap:12,marginBottom:20}}>
      {KPI.map(k=><Card key={k.label} style={{padding:14}}>
        <div style={{display:"flex",alignItems:"center",gap:6,marginBottom:6}}>
          <i className={`fa-solid ${k.icon}`} style={{fontSize:14,color:k.color}}/>
          <span style={{fontSize:11,color:"#6b7280"}}>{k.label}</span>
        </div>
        <div style={{fontSize:22,fontWeight:900,color:"#1f2937"}}>{k.value}</div>
        <div style={{fontSize:11,color:G,marginTop:2}}>{k.delta} vs last month</div>
      </Card>)}
    </div>

    <div style={{display:"grid",gridTemplateColumns:"1.4fr 1fr",gap:16,marginBottom:16}}>
      <Card>
        <div style={{fontSize:14,fontWeight:700,marginBottom:12,color:"#1f2937",display:"flex",justifyContent:"space-between"}}>
          Upcoming sessions <span style={{fontSize:12,color:G,cursor:"pointer"}}>View all →</span>
        </div>
        {SESSIONS.slice(0,5).map((s,i)=><div key={s.id} style={{display:"flex",alignItems:"center",gap:10,padding:"8px 0",borderBottom:i<4?"1px solid #f3f4f6":"none"}}>
          <div style={{width:34,height:34,borderRadius:8,background:GS,display:"flex",alignItems:"center",justifyContent:"center",flexShrink:0}}>
            <i className="fa-solid fa-calendar-day" style={{fontSize:14,color:G}}/>
          </div>
          <div style={{flex:1,minWidth:0}}>
            <div style={{fontSize:13,fontWeight:700,color:"#1f2937",overflow:"hidden",textOverflow:"ellipsis",whiteSpace:"nowrap"}}>{s.title}</div>
            <div style={{fontSize:11,color:"#6b7280"}}>{s.trainer} · {s.region} · {s.date}</div>
          </div>
          <div style={{display:"flex",gap:4,flexWrap:"wrap",justifyContent:"flex-end"}}>
            <Badge s={s.ttype.toLowerCase()} label={s.ttype}/>
            <Badge s={s.status}/>
          </div>
        </div>)}
      </Card>
      <Card>
        <div style={{fontSize:14,fontWeight:700,marginBottom:12,color:"#1f2937"}}>Completion by Mountain Peak</div>
        {[["Riyadh",91,1248],["UAE",87,640],["Bahrain",95,208],["Kuwait",73,312],["Qatar",68,185],["Jeddah",84,320],["Oman",55,96]].map(([r,v,t])=><div key={r} style={{marginBottom:8}}>
          <div style={{display:"flex",justifyContent:"space-between",fontSize:11,marginBottom:3}}>
            <span style={{color:"#6b7280"}}>{r}</span>
            <span style={{fontWeight:700,color:"#1f2937"}}>{v}% <span style={{color:"#9ca3af",fontWeight:400}}>({t})</span></span>
          </div>
          <Bar val={v} color="auto"/>
        </div>)}
      </Card>
    </div>

    <div style={{display:"grid",gridTemplateColumns:"1fr 1fr 1fr",gap:16}}>
      <Card>
        <div style={{fontSize:14,fontWeight:700,marginBottom:10,color:"#1f2937"}}>At-risk learners</div>
        {LEARNERS.filter(l=>l.status==="at-risk").map(l=><div key={l.id} style={{display:"flex",justifyContent:"space-between",alignItems:"center",padding:"6px 0",borderBottom:"1px solid #f3f4f6"}}>
          <div><div style={{fontSize:12,fontWeight:700,color:"#1f2937"}}>{l.name}</div><div style={{fontSize:11,color:"#6b7280"}}>{l.region} · {l.dept}</div></div>
          <Badge s="at-risk" label={`${l.progress}%`}/>
        </div>)}
        <div style={{marginTop:10,padding:"6px 8px",borderRadius:6,background:"#fef2f2",fontSize:12,color:DANGER}}><i className="fa-solid fa-circle-exclamation" style={{marginRight:4}}/>Auto-reminder sent</div>
      </Card>
      <Card>
        <div style={{fontSize:14,fontWeight:700,marginBottom:10,color:"#1f2937"}}>Expiring certs</div>
        {CERTS.filter(c=>c.status==="expiring").map(c=><div key={c.id} style={{padding:"6px 0",borderBottom:"1px solid #f3f4f6"}}>
          <div style={{fontSize:12,fontWeight:700,color:"#1f2937"}}>{c.name}</div>
          <div style={{fontSize:11,color:"#6b7280"}}>{c.course} · expires {c.expires}</div>
        </div>)}
        <div style={{marginTop:10,padding:"6px 8px",borderRadius:6,background:"#fffbeb",fontSize:12,color:WARN}}><i className="fa-solid fa-bell" style={{marginRight:4}}/>Reminder scheduled</div>
      </Card>
      <Card>
        <div style={{fontSize:14,fontWeight:700,marginBottom:10,color:"#1f2937"}}>🏆 Top performers</div>
        {LEARNERS.sort((a,b)=>b.score-a.score).slice(0,3).map((l,i)=><div key={l.id} style={{display:"flex",alignItems:"center",gap:8,padding:"6px 0",borderBottom:i<2?"1px solid #f3f4f6":"none"}}>
          <div style={{width:22,height:22,borderRadius:"50%",background:i===0?"#fbbf24":i===1?"#94a3b8":"#cd7c3f",display:"flex",alignItems:"center",justifyContent:"center",fontSize:11,color:"#fff",fontWeight:900,flexShrink:0}}>{i+1}</div>
          <div style={{flex:1}}><div style={{fontSize:12,fontWeight:700,color:"#1f2937"}}>{l.name.split(" ")[0]}</div><div style={{fontSize:11,color:"#6b7280"}}>{l.score}% · {l.points}pts · 🔥{l.streak}</div></div>
        </div>)}
      </Card>
    </div>
  </div>;
}

// ── SCHEDULE ──
function Schedule(){
  const [filter,setFilter]=useState("all");
  const types=["all",...new Set(SESSIONS.map(s=>s.ttype))];
  const filtered=filter==="all"?SESSIONS:SESSIONS.filter(s=>s.ttype===filter);
  const tc={Blanket:INFO,Targeted:WARN,"New Meal":G,OJT:"#8b5cf6"};
  return <div>
    <SectionHead title="Training schedule" subtitle="All mountain peaks · Slack reminders enabled">
      <Btn variant="primary"><i className="fa-solid fa-plus"/> New session</Btn>
    </SectionHead>
    <div style={{display:"flex",gap:8,marginBottom:14,flexWrap:"wrap"}}>
      {types.map(t=><button key={t} onClick={()=>setFilter(t)} style={{padding:"5px 12px",borderRadius:20,border:`1px solid ${filter===t?G:"#e5e7eb"}`,background:filter===t?GS:"transparent",color:filter===t?G:"#6b7280",fontSize:12,cursor:"pointer",fontWeight:filter===t?700:400}}>{t==="all"?"All types":t}</button>)}
    </div>
    <div style={{overflowX:"auto"}}>
      <Card style={{padding:0,overflow:"hidden"}}>
        <table style={{width:"100%",borderCollapse:"collapse",fontSize:13,minWidth:700}}>
          <thead><tr style={{background:"#f9fafb"}}>
            {["Training","Trainer","Region","Date","Type","Training type","Status"].map(h=><th key={h} style={{padding:"10px 12px",textAlign:"left",fontWeight:700,color:"#6b7280",fontSize:11}}>{h}</th>)}
          </tr></thead>
          <tbody>{filtered.map((s,i)=><tr key={s.id} style={{borderTop:"1px solid #f3f4f6"}}>
            <td style={{padding:"10px 12px",fontWeight:700,color:"#1f2937"}}>{s.title}</td>
            <td style={{padding:"10px 12px",color:"#6b7280"}}>{s.trainer}</td>
            <td style={{padding:"10px 12px",color:"#6b7280"}}>{s.region}</td>
            <td style={{padding:"10px 12px",color:"#6b7280"}}>{s.date}</td>
            <td style={{padding:"10px 12px"}}><Badge s={s.type==="OJT"?"at-risk":"active"} label={s.type}/></td>
            <td style={{padding:"10px 12px"}}><span style={{fontSize:11,padding:"2px 8px",borderRadius:20,background:`${tc[s.ttype]}18`,color:tc[s.ttype],fontWeight:700}}>{s.ttype}</span></td>
            <td style={{padding:"10px 12px"}}><Badge s={s.status}/></td>
          </tr>)}</tbody>
        </table>
      </Card>
    </div>
  </div>;
}

// ── TRAINING PLAN ──
function TrainingPlan(){
  const plan={title:"June 2026 Training Plan — Riyadh",sections:[
    {title:"Kitchen Operations",rows:[
      {sn:"1.1",topic:"FSMS Refresher",trainer:"Ahmed K.",type:"Blanket",status:"completed",target:"Jun 5",actual:"Jun 5",kpi:"90% pass rate"},
      {sn:"1.2",topic:"Knife Safety Protocol",trainer:"Ahmad T.",type:"Targeted",status:"in-progress",target:"Jun 15",actual:"—",kpi:"0 incidents"},
      {sn:"1.3",topic:"New Summer Menu",trainer:"Noor A.",type:"New Meal",status:"pending",target:"Jun 28",actual:"—",kpi:"85% pass rate"},
    ]},
    {title:"Dispatch & Logistics",rows:[
      {sn:"2.1",topic:"Cold Chain Compliance",trainer:"Faisal R.",type:"Blanket",status:"completed",target:"Jun 8",actual:"Jun 9",kpi:"95% attendance"},
      {sn:"2.2",topic:"Packaging Standards OJT",trainer:"Sara M.",type:"OJT",status:"scheduled",target:"Jun 22",actual:"—",kpi:"Feedback completion"},
    ]},
  ]};
  const tc={Blanket:INFO,Targeted:WARN,"New Meal":G,OJT:"#8b5cf6"};
  return <div>
    <SectionHead title={plan.title} subtitle="Structured monthly plan · 5 items">
      <Btn><i className="fa-solid fa-copy"/> Duplicate</Btn>
      <Btn variant="primary">Publish plan</Btn>
    </SectionHead>
    {plan.sections.map((sec,si)=><Card key={si} style={{marginBottom:14,padding:0,overflow:"hidden"}}>
      <div style={{padding:"10px 16px",background:"#f9fafb",borderBottom:"1px solid #e5e7eb",fontSize:13,fontWeight:700,color:"#1f2937"}}>{sec.title}</div>
      <div style={{overflowX:"auto"}}><table style={{width:"100%",borderCollapse:"collapse",fontSize:12,minWidth:600}}>
        <thead><tr style={{background:"#fff"}}>{["#","Topic","Trainer","Type","Trainer KPI","Target","Actual","Status"].map(h=><th key={h} style={{padding:"8px 12px",textAlign:"left",fontWeight:700,color:"#9ca3af",fontSize:11,borderBottom:"1px solid #e5e7eb"}}>{h}</th>)}</tr></thead>
        <tbody>{sec.rows.map((row,ri)=><tr key={ri} style={{borderTop:"1px solid #f3f4f6"}}>
          <td style={{padding:"8px 12px",color:"#9ca3af"}}>{row.sn}</td>
          <td style={{padding:"8px 12px",fontWeight:700,color:"#1f2937"}}>{row.topic}</td>
          <td style={{padding:"8px 12px",color:"#6b7280"}}>{row.trainer}</td>
          <td style={{padding:"8px 12px"}}><span style={{fontSize:11,padding:"2px 7px",borderRadius:20,background:`${tc[row.type]}18`,color:tc[row.type],fontWeight:700}}>{row.type}</span></td>
          <td style={{padding:"8px 12px",color:"#6b7280"}}>{row.kpi}</td>
          <td style={{padding:"8px 12px",color:"#6b7280"}}>{row.target}</td>
          <td style={{padding:"8px 12px",color:"#6b7280"}}>{row.actual}</td>
          <td style={{padding:"8px 12px"}}><Badge s={row.status}/></td>
        </tr>)}</tbody>
      </table></div>
    </Card>)}
  </div>;
}

// ── COURSES ──
function Courses(){
  const [search,setSearch]=useState("");
  const filtered=COURSES.filter(c=>c.title.toLowerCase().includes(search.toLowerCase()));
  return <div>
    <SectionHead title="Course library" subtitle="LMS · version control · bulk upload">
      <input value={search} onChange={e=>setSearch(e.target.value)} placeholder="Search…" style={{padding:"6px 12px",borderRadius:8,border:"1px solid #e5e7eb",fontSize:13,width:180}}/>
      <Btn variant="primary"><i className="fa-solid fa-plus"/> New course</Btn>
    </SectionHead>
    <div style={{display:"grid",gridTemplateColumns:"repeat(auto-fill,minmax(260px,1fr))",gap:14}}>
      {filtered.map(c=><Card key={c.id} style={{cursor:"pointer"}}>
        <div style={{display:"flex",justifyContent:"space-between",marginBottom:10}}>
          <span style={{fontSize:24}}>{c.badge}</span>
          <div style={{display:"flex",flexDirection:"column",alignItems:"flex-end",gap:4}}>
            <span style={{fontSize:11,padding:"2px 8px",borderRadius:20,background:GS,color:G,fontWeight:700}}>{c.dept}</span>
            {c.prereq&&<span style={{fontSize:10,color:"#9ca3af"}}>🔒 prereq</span>}
          </div>
        </div>
        <div style={{fontSize:14,fontWeight:700,color:"#1f2937",marginBottom:4}}>{c.title}</div>
        <div style={{fontSize:12,color:"#6b7280",marginBottom:10}}>{c.modules} modules · {c.enrolled} enrolled · ⭐{c.rating}</div>
        <Bar val={c.completion} color="auto"/>
        <div style={{display:"flex",justifyContent:"space-between",fontSize:11,color:"#6b7280",marginTop:4}}>
          <span>{c.completion}% completion</span>
          <span>Pass rate: {c.pass_rate}%</span>
        </div>
      </Card>)}
    </div>
  </div>;
}

// ── LEARNING PATH ──
function LearningPath(){
  return <div>
    <SectionHead title="My learning path" subtitle="Progressive unlock — complete a course to access the next"/>
    <div style={{position:"relative",paddingLeft:32}}>
      <div style={{position:"absolute",left:11,top:0,bottom:0,width:2,background:"#e5e7eb"}}/>
      {LP.map((step,i)=><div key={step.id} style={{position:"relative",marginBottom:14}}>
        <div style={{position:"absolute",left:-21,top:14,width:20,height:20,borderRadius:"50%",background:step.status==="completed"?G:step.status==="in-progress"?INFO:"#e5e7eb",display:"flex",alignItems:"center",justifyContent:"center",border:"2px solid #f5f5f5"}}>
          {step.status==="completed"&&<i className="fa-solid fa-check" style={{fontSize:9,color:"#fff"}}/>}
          {step.status==="in-progress"&&<div style={{width:6,height:6,borderRadius:"50%",background:"#fff"}}/>}
        </div>
        <Card style={{opacity:step.unlocked?1:0.6,background:step.status==="in-progress"?"#eff6ff":"#fff"}}>
          <div style={{display:"flex",justifyContent:"space-between",alignItems:"flex-start"}}>
            <div style={{flex:1}}>
              <div style={{display:"flex",alignItems:"center",gap:8,marginBottom:4}}>
                {!step.unlocked&&<i className="fa-solid fa-lock" style={{fontSize:12,color:"#9ca3af"}}/>}
                <span style={{fontSize:14,fontWeight:700,color:"#1f2937"}}>{step.title}</span>
                <Badge s={step.status}/>
              </div>
              {!step.unlocked&&<div style={{fontSize:12,color:"#9ca3af"}}>Requires: {step.prereq}</div>}
              {step.status==="in-progress"&&<div style={{marginTop:8}}><div style={{fontSize:12,color:"#6b7280",marginBottom:4}}>{step.progress}% complete</div><Bar val={step.progress}/></div>}
              {step.status==="completed"&&<div style={{fontSize:12,color:G,marginTop:4}}>Score: {step.score}% ✅</div>}
            </div>
            {step.unlocked&&step.status!=="completed"&&<Btn variant="primary" style={{marginLeft:12}}>{step.status==="in-progress"?"Resume":"Start"}</Btn>}
          </div>
        </Card>
      </div>)}
    </div>
  </div>;
}

// ── EXAMS ──
function Exams(){
  const [mode,setMode]=useState("list");
  const [cur,setCur]=useState(0);
  const [ans,setAns]=useState({});
  const [submitted,setSubmitted]=useState(false);
  const [timeLeft,setTimeLeft]=useState(300);

  useEffect(()=>{
    if(mode==="take"&&!submitted){
      const t=setInterval(()=>setTimeLeft(x=>x>0?x-1:0),1000);
      return ()=>clearInterval(t);
    }
  },[mode,submitted]);

  const mins=Math.floor(timeLeft/60),secs=String(timeLeft%60).padStart(2,"0");
  const score=Object.entries(ans).filter(([i,v])=>QS[i].ans===v).length;
  const passed=score>=3;

  if(mode==="take"&&!submitted){
    const q=QS[cur];
    return <div style={{maxWidth:600}}>
      <div style={{display:"flex",justifyContent:"space-between",alignItems:"center",marginBottom:16}}>
        <button onClick={()=>setMode("list")} style={{background:"none",border:"none",color:G,cursor:"pointer",fontSize:13}}><i className="fa-solid fa-arrow-left"/> Back</button>
        <div style={{display:"flex",gap:12,alignItems:"center"}}>
          <span style={{fontSize:12,color:timeLeft<60?DANGER:"#6b7280"}}>⏱ {mins}:{secs}</span>
          <span style={{fontSize:12,color:"#6b7280"}}>Q{cur+1} of {QS.length}</span>
        </div>
      </div>
      <div style={{marginBottom:12}}><Bar val={(cur+1)*20}/></div>
      <Card>
        <div style={{fontSize:15,fontWeight:700,color:"#1f2937",marginBottom:16}}>{q.q}</div>
        {q.opts.map((o,oi)=><div key={oi} onClick={()=>setAns(a=>({...a,[cur]:oi}))} style={{padding:"10px 14px",borderRadius:8,border:`1px solid ${ans[cur]===oi?G:"#e5e7eb"}`,background:ans[cur]===oi?GS:"transparent",marginBottom:8,cursor:"pointer",fontSize:13,color:"#1f2937"}}>
          <span style={{fontWeight:700,color:ans[cur]===oi?G:"#9ca3af",marginRight:8}}>{["A","B","C","D"][oi]}.</span>{o}
        </div>)}
        <div style={{display:"flex",justifyContent:"space-between",marginTop:12}}>
          <Btn onClick={()=>setCur(c=>Math.max(0,c-1))} style={{opacity:cur===0?0.4:1}}>← Prev</Btn>
          {cur<QS.length-1?<Btn variant="primary" onClick={()=>setCur(c=>c+1)}>Next →</Btn>:<Btn variant="primary" onClick={()=>setSubmitted(true)}>Submit exam</Btn>}
        </div>
      </Card>
    </div>;
  }

  if(mode==="take"&&submitted){
    return <div style={{maxWidth:600}}>
      <Card style={{textAlign:"center",padding:32,background:passed?GS:"#fef2f2",border:`1px solid ${passed?GB:"#fecaca"}`}}>
        <div style={{fontSize:48}}>{passed?"🏅":"📝"}</div>
        <div style={{fontSize:22,fontWeight:900,color:"#1f2937",marginTop:12}}>{score}/{QS.length} correct</div>
        <div style={{fontSize:14,color:"#6b7280",marginTop:4}}>{Math.round(score/QS.length*100)}% — <strong style={{color:passed?G:DANGER}}>{passed?"PASSED":"FAILED"}</strong></div>
        {!passed&&<div style={{marginTop:12,padding:"8px 12px",borderRadius:8,background:"#fef2f2",fontSize:13,color:DANGER}}>1 retake remaining. Review material first.</div>}
        <div style={{display:"flex",gap:8,justifyContent:"center",marginTop:16}}>
          {!passed&&<Btn variant="primary" onClick={()=>{setAns({});setSubmitted(false);setCur(0);}}>Retake exam</Btn>}
          <Btn onClick={()=>{setMode("list");setAns({});setSubmitted(false);setCur(0);}}>Back</Btn>
        </div>
      </Card>
      <Card style={{marginTop:14}}>
        <div style={{fontSize:13,fontWeight:700,marginBottom:10}}>Question review</div>
        {QS.map((q,qi)=>{
          const correct=ans[qi]===q.ans;
          return <div key={qi} style={{padding:"8px 0",borderBottom:"1px solid #f3f4f6",fontSize:12}}>
            <div style={{display:"flex",gap:6,marginBottom:4}}><span>{correct?"✅":"❌"}</span><span style={{color:"#1f2937"}}>{q.q}</span></div>
            {!correct&&<div style={{color:G,paddingLeft:20}}>Correct: {q.opts[q.ans]}</div>}
          </div>;
        })}
      </Card>
    </div>;
  }

  return <div>
    <SectionHead title="Exams" subtitle="Randomized · max 2 retakes · auto-scored · public links">
      <Btn variant="primary"><i className="fa-solid fa-plus"/> Create exam link</Btn>
    </SectionHead>
    <div style={{display:"grid",gridTemplateColumns:"repeat(auto-fill,minmax(270px,1fr))",gap:14}}>
      {COURSES.map((c,i)=><Card key={c.id}>
        <div style={{fontSize:14,fontWeight:700,color:"#1f2937",marginBottom:4}}>{c.title}</div>
        <div style={{fontSize:12,color:"#6b7280",marginBottom:10}}>{c.dept} · Pass rate: {c.pass_rate}%</div>
        <div style={{display:"flex",justifyContent:"space-between",fontSize:11,color:"#6b7280",marginBottom:10}}>
          <span>Pass: 8/10</span><span>Retakes: 2</span><span>Randomized ✓</span>
        </div>
        <div style={{display:"flex",gap:6}}>
          {i===0&&<Btn variant="primary" onClick={()=>{setMode("take");setAns({});setSubmitted(false);setCur(0);setTimeLeft(300);}} style={{flex:1}}>Take exam</Btn>}
          <Btn variant="outline" style={{flex:1}}><i className="fa-solid fa-link"/> Share link</Btn>
        </div>
      </Card>)}
    </div>
  </div>;
}

// ── LEARNERS ──
function Learners(){
  const [search,setSearch]=useState("");
  const filtered=LEARNERS.filter(l=>l.name.toLowerCase().includes(search.toLowerCase()));
  return <div>
    <SectionHead title="Learners" subtitle="Trainees across all Mountain Peaks">
      <input value={search} onChange={e=>setSearch(e.target.value)} placeholder="Search learner…" style={{padding:"6px 12px",borderRadius:8,border:"1px solid #e5e7eb",fontSize:13,width:180}}/>
      <Btn><i className="fa-solid fa-file-export"/> Export CSV</Btn>
      <Btn variant="primary"><i className="fa-solid fa-plus"/> Add learner</Btn>
    </SectionHead>
    <div style={{overflowX:"auto"}}><Card style={{padding:0,overflow:"hidden"}}>
      <table style={{width:"100%",borderCollapse:"collapse",fontSize:13,minWidth:700}}>
        <thead><tr style={{background:"#f9fafb"}}>{["Name","Region","Dept","Progress","Score","Streak","Points","Rank","Cert","Status"].map(h=><th key={h} style={{padding:"10px 12px",textAlign:"left",fontWeight:700,color:"#6b7280",fontSize:11}}>{h}</th>)}</tr></thead>
        <tbody>{filtered.map(l=><tr key={l.id} style={{borderTop:"1px solid #f3f4f6"}}>
          <td style={{padding:"10px 12px",fontWeight:700,color:"#1f2937"}}>{l.name}</td>
          <td style={{padding:"10px 12px",color:"#6b7280",fontSize:12}}>{l.region}</td>
          <td style={{padding:"10px 12px",color:"#6b7280",fontSize:12}}>{l.dept}</td>
          <td style={{padding:"10px 12px",width:120}}><div style={{fontSize:11,color:"#6b7280",marginBottom:3}}>{l.progress}%</div><Bar val={l.progress} color="auto"/></td>
          <td style={{padding:"10px 12px",color:"#6b7280",fontSize:12}}>{l.score}%</td>
          <td style={{padding:"10px 12px",fontSize:12}}>🔥{l.streak}</td>
          <td style={{padding:"10px 12px",fontSize:12,fontWeight:700,color:G}}>{l.points}</td>
          <td style={{padding:"10px 12px",fontSize:12,fontWeight:700,color:"#6b7280"}}>#{l.rank}</td>
          <td style={{padding:"10px 12px"}}>{l.cert?"🏅":"—"}</td>
          <td style={{padding:"10px 12px"}}><Badge s={l.status}/></td>
        </tr>)}</tbody>
      </table>
    </Card></div>
  </div>;
}

// ── ANALYTICS ──
function Analytics(){
  const bars=[72,81,68,91,76,88];
  const months=["Jan","Feb","Mar","Apr","May","Jun"];
  return <div>
    <SectionHead title="Analytics" subtitle="Custom dashboards · ROI · AI insights · PDF export">
      <Btn><i className="fa-brands fa-slack"/> Send to Slack</Btn>
      <Btn variant="outline"><i className="fa-solid fa-file-export"/> Export PDF</Btn>
    </SectionHead>
    <div style={{display:"grid",gridTemplateColumns:"2fr 1fr",gap:16,marginBottom:16}}>
      <Card>
        <div style={{fontSize:14,fontWeight:700,marginBottom:16,color:"#1f2937"}}>Monthly completion rate</div>
        <div style={{display:"flex",alignItems:"flex-end",gap:10,height:130}}>
          {bars.map((v,i)=><div key={i} style={{flex:1,display:"flex",flexDirection:"column",alignItems:"center",gap:4}}>
            <div style={{fontSize:11,color:"#6b7280"}}>{v}%</div>
            <div style={{width:"100%",height:`${v}%`,background:i===5?G:"#e5e7eb",borderRadius:"4px 4px 0 0",minHeight:6,transition:"height .3s"}}/>
            <div style={{fontSize:11,color:"#6b7280"}}>{months[i]}</div>
          </div>)}
        </div>
      </Card>
      <Card>
        <div style={{fontSize:14,fontWeight:700,marginBottom:14,color:"#1f2937"}}>Training type split</div>
        {[["Classroom",62,INFO],["OJT",30,"#8b5cf6"],["E-Learning",8,G]].map(([t,v,c])=><div key={t} style={{marginBottom:12}}>
          <div style={{display:"flex",justifyContent:"space-between",fontSize:12,marginBottom:4}}>
            <span style={{color:"#6b7280"}}>{t}</span><span style={{fontWeight:700,color:"#1f2937"}}>{v}%</span>
          </div>
          <Bar val={v} color={c}/>
        </div>)}
      </Card>
    </div>
    <div style={{display:"grid",gridTemplateColumns:"1fr 1fr",gap:16,marginBottom:16}}>
      <Card>
        <div style={{fontSize:14,fontWeight:700,marginBottom:12,color:"#1f2937"}}>Targeted training ROI</div>
        {[["Food Safety",42,"BD 8,400",G],["Packaging Errors",28,"BD 3,200",INFO],["Customer Complaints",61,"BD 12,200",G]].map(([t,r,s,c])=><div key={t} style={{marginBottom:10,padding:"10px 12px",borderRadius:8,background:"#f9fafb",border:"1px solid #e5e7eb"}}>
          <div style={{fontSize:13,fontWeight:700,color:"#1f2937",marginBottom:6}}>{t}</div>
          <div style={{display:"flex",gap:16,fontSize:12}}>
            <span style={{color:"#6b7280"}}>Complaint ↓ <strong style={{color:c}}>{r}%</strong></span>
            <span style={{color:"#6b7280"}}>Saved <strong style={{color:c}}>{s}</strong></span>
          </div>
        </div>)}
      </Card>
      <Card>
        <div style={{fontSize:14,fontWeight:700,marginBottom:12,color:"#1f2937"}}>🤖 AI insights</div>
        <div style={{padding:"10px 12px",borderRadius:8,background:GS,border:`1px solid ${GB}`,marginBottom:10,fontSize:12,color:"#1f2937"}}>
          <div style={{fontWeight:700,marginBottom:4}}>Skill gap detected</div>
          <div style={{color:"#6b7280"}}>Cold chain quiz: 65% fail on "temperature zones" — recommend targeted micro-lesson for Logistics in Qatar & Oman.</div>
        </div>
        <div style={{padding:"10px 12px",borderRadius:8,background:"#fffbeb",border:"1px solid #fde68a",fontSize:12,color:"#1f2937"}}>
          <div style={{fontWeight:700,marginBottom:4}}>⚠️ Low-performance course</div>
          <div style={{color:"#6b7280"}}>Cold Chain & Logistics: 58% completion — AI suggests shorter modules + content refresh.</div>
        </div>
      </Card>
    </div>
    <Card>
      <div style={{fontSize:14,fontWeight:700,marginBottom:12,color:"#1f2937"}}>Mountain Peak comparison</div>
      <div style={{display:"grid",gridTemplateColumns:"repeat(auto-fill,minmax(120px,1fr))",gap:10}}>
        {[["Riyadh",91,1248],["UAE",87,640],["Bahrain",95,208],["Kuwait",73,312],["Qatar",68,185],["Jeddah",84,320],["Oman",55,96]].map(([r,c,t])=><div key={r} style={{padding:12,border:"1px solid #e5e7eb",borderRadius:10,textAlign:"center"}}>
          <div style={{fontSize:13,fontWeight:700,color:"#1f2937",marginBottom:2}}>{r}</div>
          <div style={{fontSize:22,fontWeight:900,color:c>85?G:c>70?WARN:DANGER}}>{c}%</div>
          <div style={{fontSize:11,color:"#9ca3af"}}>{t} trainees</div>
        </div>)}
      </div>
    </Card>
  </div>;
}

// ── CERTIFICATES ──
function Certificates(){
  return <div>
    <SectionHead title="Certificates" subtitle="Auto-issued on completion · customizable branding · expiry tracking"/>
    <div style={{display:"grid",gridTemplateColumns:"repeat(auto-fill,minmax(270px,1fr))",gap:14}}>
      {CERTS.map(c=><Card key={c.id} style={{border:`1px solid ${c.status==="expiring"?"#fde68a":"#e5e7eb"}`,background:c.status==="expiring"?"#fffbeb":"#fff"}}>
        <div style={{display:"flex",justifyContent:"space-between",marginBottom:10}}><span style={{fontSize:28}}>🏅</span><Badge s={c.status}/></div>
        <div style={{fontSize:14,fontWeight:700,color:"#1f2937"}}>{c.name}</div>
        <div style={{fontSize:12,color:"#6b7280",margin:"4px 0 10px"}}>{c.course}</div>
        <div style={{display:"flex",justifyContent:"space-between",fontSize:11,color:"#6b7280",marginBottom:10}}>
          <span>Issued {c.issued}</span><span>Expires {c.expires}</span>
        </div>
        <div style={{display:"flex",gap:6}}>
          <Btn variant="outline" style={{flex:1,padding:"5px 8px"}}><i className="fa-solid fa-download"/> Download</Btn>
          <Btn style={{flex:1,padding:"5px 8px"}}>Preview</Btn>
        </div>
      </Card>)}
    </div>
  </div>;
}

// ── GAMIFICATION ──
function Gamification(){
  const sorted=[...LEARNERS].sort((a,b)=>b.points-a.points);
  return <div>
    <SectionHead title="Leaderboard" subtitle="Points · streaks · badges · ranks · milestones"/>
    <div style={{display:"grid",gridTemplateColumns:"1fr 1fr",gap:16}}>
      <div>
        <Card style={{marginBottom:14,background:`linear-gradient(135deg,${GS},#fff)`,border:`1px solid ${GB}`}}>
          <div style={{fontSize:13,fontWeight:700,color:G,marginBottom:12}}>🏆 Top 3 this month</div>
          {sorted.slice(0,3).map((l,i)=><div key={l.id} style={{display:"flex",alignItems:"center",gap:10,padding:"8px 0",borderBottom:i<2?"1px solid #e5e7eb":"none"}}>
            <span style={{fontSize:20}}>{"🥇🥈🥉"[i*2]}{"🥇🥈🥉"[i*2+1]}</span>
            <div style={{flex:1}}><div style={{fontSize:13,fontWeight:700,color:"#1f2937"}}>{l.name}</div><div style={{fontSize:11,color:"#6b7280"}}>{l.region}</div></div>
            <div style={{textAlign:"right"}}><div style={{fontSize:14,fontWeight:700,color:G}}>{l.points}</div><div style={{fontSize:11,color:"#9ca3af"}}>pts</div></div>
          </div>)}
        </Card>
        <Card>
          <div style={{fontSize:13,fontWeight:700,color:"#1f2937",marginBottom:12}}>Full ranking</div>
          {sorted.map((l,i)=><div key={l.id} style={{display:"flex",alignItems:"center",gap:8,padding:"6px 0",borderBottom:"1px solid #f3f4f6"}}>
            <span style={{fontSize:12,fontWeight:700,color:"#9ca3af",width:18}}>#{i+1}</span>
            <span style={{fontSize:12,flex:1,color:"#1f2937"}}>{l.name}</span>
            <span style={{fontSize:12}}>🔥{l.streak}</span>
            <span style={{fontSize:12,fontWeight:700,color:G}}>{l.points}pts</span>
          </div>)}
        </Card>
      </div>
      <div>
        <Card style={{marginBottom:14}}>
          <div style={{fontSize:13,fontWeight:700,marginBottom:12,color:"#1f2937"}}>Badges earned</div>
          {[["🏅","Food Safety Champion","90%+ on FSMS"],["⚡","Streak Master","7-day streak"],["📚","Course Completer","3+ courses done"],["🎯","Top Scorer","Highest score in MP"]].map(([icon,title,desc])=><div key={title} style={{display:"flex",gap:10,padding:"8px 0",borderBottom:"1px solid #f3f4f6"}}>
            <span style={{fontSize:22}}>{icon}</span>
            <div><div style={{fontSize:13,fontWeight:700,color:"#1f2937"}}>{title}</div><div style={{fontSize:11,color:"#6b7280"}}>{desc}</div></div>
          </div>)}
        </Card>
        <Card>
          <div style={{fontSize:13,fontWeight:700,marginBottom:12,color:"#1f2937"}}>Milestones</div>
          {[["First course completed","✅",100],["5-day streak","✅",100],["10 courses done","🔒",40],["Certify in 3 areas","🔒",66]].map(([m,icon,p])=><div key={m} style={{marginBottom:10}}>
            <div style={{display:"flex",justifyContent:"space-between",fontSize:12,marginBottom:4}}>
              <span style={{color:"#6b7280"}}>{icon} {m}</span>
              <span style={{fontWeight:700,color:p===100?G:"#9ca3af"}}>{p}%</span>
            </div>
            <Bar val={p} color={p===100?G:WARN}/>
          </div>)}
        </Card>
      </div>
    </div>
  </div>;
}

// ── NOTIFICATIONS ──
function Notifications({notifs,setNotifs}){
  const unread=notifs.filter(n=>!n.read).length;
  const icons={reminder:"fa-bell",completion:"fa-circle-check",alert:"fa-triangle-exclamation",report:"fa-chart-bar",cert:"fa-certificate"};
  const colors={reminder:INFO,completion:G,alert:DANGER,report:"#8b5cf6",cert:WARN};
  return <div>
    <SectionHead title="Notifications" subtitle={`Slack · Email · In-app · ${unread} unread`}>
      <Btn onClick={()=>setNotifs(n=>n.map(x=>({...x,read:true})))}>Mark all read</Btn>
    </SectionHead>
    <Card style={{padding:0,overflow:"hidden"}}>
      {notifs.map((n,i)=><div key={n.id} onClick={()=>setNotifs(ns=>ns.map(x=>x.id===n.id?{...x,read:true}:x))} style={{display:"flex",gap:12,padding:"14px 16px",borderBottom:i<notifs.length-1?"1px solid #f3f4f6":"none",background:n.read?"#fff":"#f9fafb",cursor:"pointer"}}>
        <div style={{width:34,height:34,borderRadius:8,background:`${colors[n.type]}18`,display:"flex",alignItems:"center",justifyContent:"center",flexShrink:0}}>
          <i className={`fa-solid ${icons[n.type]}`} style={{fontSize:15,color:colors[n.type]}}/>
        </div>
        <div style={{flex:1}}><div style={{fontSize:13,color:"#1f2937",fontWeight:n.read?400:700}}>{n.msg}</div><div style={{fontSize:11,color:"#9ca3af",marginTop:2}}>{n.time}</div></div>
        {!n.read&&<div style={{width:8,height:8,borderRadius:"50%",background:G,marginTop:6,flexShrink:0}}/>}
      </div>)}
    </Card>
  </div>;
}

// ── SETTINGS ──
function Settings(){
  const features=[
    {cat:"Analytics & Reporting",items:["Custom dashboards (role/MP/region)","Export CSV / PDF / Google Sheets","Training ROI tracking","AI skill gap analysis","BI tools integration","Course performance insights"]},
    {cat:"Automation & Workflow",items:["Auto reminders (email/Slack)","Completion notifications","Retake control (max 2)","Randomized quiz questions","Post-training survey auto-trigger","Prerequisite course enforcement","Complaint-based training triggers"]},
    {cat:"Content & LMS",items:["Bulk upload (courses/materials/quizzes)","Version control with rollback","Content reuse across courses","Scheduled publish/unpublish","Archive without data loss","AI quiz & content generation","Google Forms import"]},
    {cat:"Mobile & Access",items:["Mobile-responsive (iOS/Android)","Push notifications","RTL support (Arabic)","Multi-language (80+ via KREDO)","Offline learning (Phase 2)","Low bandwidth optimized"]},
    {cat:"Gamification",items:["Leaderboards & rankings","Badges, points, rewards","Streak tracking","Milestone rewards","Customizable certificates","Interactive quiz games"]},
    {cat:"Security & Compliance",items:["RBAC (6 role levels)","2FA/MFA support","SSO (Single Sign-On)","ISO 27001 / GDPR","Employee ID / phone login","Data export & ownership","Audit logging","Data encryption (in transit + at rest)"]},
    {cat:"Integrations",items:["Slack (notifications + reports)","Google Workspace / Drive","HRIS sync","Notion","Resend email","Training chatbot API (Phase 2)","API & webhooks","Supabase / PostgreSQL"]},
  ];
  return <div>
    <SectionHead title="Platform features" subtitle="PRD v2.0 · Next.js 16 + Supabase + Vercel · Calo TMS+LMS"/>
    <div style={{marginBottom:16,padding:14,borderRadius:12,background:GS,border:`1px solid ${GB}`}}>
      <div style={{fontSize:13,fontWeight:700,color:G,marginBottom:8}}>Tech stack</div>
      <div style={{display:"flex",gap:8,flexWrap:"wrap"}}>
        {["Next.js 16","React 19","Supabase","Vercel","Tailwind CSS 4","Lato","Slack API","Resend","Google Forms API","pdfkit","bcryptjs","FullCalendar 6"].map(t=><span key={t} style={{fontSize:11,padding:"2px 8px",borderRadius:20,background:"#fff",border:`1px solid ${GB}`,color:G,fontWeight:700}}>{t}</span>)}
      </div>
    </div>
    <div style={{display:"grid",gridTemplateColumns:"repeat(auto-fill,minmax(300px,1fr))",gap:14}}>
      {features.map(f=><Card key={f.cat}>
        <div style={{fontSize:13,fontWeight:700,color:"#1f2937",marginBottom:10}}>{f.cat}</div>
        {f.items.map(item=><div key={item} style={{display:"flex",alignItems:"center",gap:8,padding:"4px 0",borderBottom:"1px solid #f3f4f6",fontSize:12}}>
          <i className="fa-solid fa-circle-check" style={{fontSize:13,color:G,flexShrink:0}}/>
          <span style={{color:"#6b7280"}}>{item}</span>
        </div>)}
      </Card>)}
    </div>
  </div>;
}

// ── DEPLOY GUIDE ──
function DeployGuide(){
  const steps=[
    {icon:"fa-github",title:"1. Push to GitHub",desc:"Create a new repo and push this file. Or drag index.html to Netlify directly."},
    {icon:"fa-bolt",title:"2. Connect to Vercel",desc:"Go to vercel.com → New Project → Import your GitHub repo → Deploy. Done. You get a live HTTPS URL in 60 seconds."},
    {icon:"fa-layer-group",title:"3. Add to existing TMS repo",desc:"Drop this into your calo-training-management.vercel.app repo as /pages/prototype.html and it auto-deploys."},
    {icon:"fa-cloud-arrow-up",title:"4. Netlify drag-and-drop",desc:"Go to netlify.com → Sites → drag this HTML file. Instant public URL, no account needed."},
    {icon:"fa-code",title:"5. Upgrade to Next.js",desc:"When ready to productionize, the React components here map 1:1 to Next.js pages. Run: npx create-next-app@latest calo-lms --typescript --tailwind --app"},
  ];
  return <div>
    <SectionHead title="Deploy this prototype" subtitle="Get a live URL in under 2 minutes"/>
    <div style={{display:"grid",gridTemplateColumns:"repeat(auto-fill,minmax(280px,1fr))",gap:14}}>
      {steps.map(s=><Card key={s.title}>
        <div style={{width:40,height:40,borderRadius:10,background:GS,display:"flex",alignItems:"center",justifyContent:"center",marginBottom:12}}>
          <i className={`fa-solid ${s.icon}`} style={{fontSize:18,color:G}}/>
        </div>
        <div style={{fontSize:14,fontWeight:700,color:"#1f2937",marginBottom:6}}>{s.title}</div>
        <div style={{fontSize:13,color:"#6b7280",lineHeight:1.6}}>{s.desc}</div>
      </Card>)}
    </div>
    <Card style={{marginTop:16,background:GS,border:`1px solid ${GB}`}}>
      <div style={{fontSize:13,fontWeight:700,color:G,marginBottom:8}}>Quick deploy command</div>
      <div style={{fontFamily:"monospace",fontSize:13,background:"#fff",padding:"12px 14px",borderRadius:8,border:`1px solid ${GB}`,color:"#1f2937",lineHeight:1.8}}>
        # Option A — Netlify (fastest)<br/>
        npx netlify-cli deploy --prod --dir=.<br/><br/>
        # Option B — Vercel<br/>
        npx vercel --prod<br/><br/>
        # Option C — GitHub Pages<br/>
        # Push index.html to /docs folder → enable Pages in repo settings
      </div>
    </Card>
  </div>;
}

// ── NAV CONFIG ──
const NAV=[
  {id:"dashboard",icon:"fa-layout-grid",label:"Dashboard",sec:"Overview"},
  {id:"schedule",icon:"fa-calendar",label:"Schedule",sec:"TMS"},
  {id:"training-plan",icon:"fa-clipboard-list",label:"Training Plans",sec:"TMS"},
  {id:"courses",icon:"fa-book-open",label:"Courses",sec:"LMS"},
  {id:"learning-path",icon:"fa-route",label:"Learning Paths",sec:"LMS"},
  {id:"exams",icon:"fa-pencil",label:"Exams",sec:"LMS"},
  {id:"learners",icon:"fa-users",label:"Learners",sec:"People"},
  {id:"analytics",icon:"fa-chart-bar",label:"Analytics",sec:"Insights"},
  {id:"certificates",icon:"fa-certificate",label:"Certificates",sec:"Insights"},
  {id:"gamification",icon:"fa-trophy",label:"Leaderboard",sec:"Insights"},
  {id:"notifications",icon:"fa-bell",label:"Notifications",sec:"System"},
  {id:"settings",icon:"fa-gear",label:"Settings",sec:"System"},
  {id:"deploy",icon:"fa-cloud-arrow-up",label:"Deploy guide",sec:"System"},
];

const VIEWS={dashboard:Dashboard,schedule:Schedule,"training-plan":TrainingPlan,courses:Courses,"learning-path":LearningPath,exams:Exams,learners:Learners,analytics:Analytics,certificates:Certificates,gamification:Gamification,notifications:Notifications,settings:Settings,deploy:DeployGuide};

// ── ROOT APP ──
function App(){
  const [page,setPage]=useState("dashboard");
  const [role,setRole]=useState("Coordinator");
  const [region,setRegion]=useState("Riyadh");
  const [notifs,setNotifs]=useState(NOTIFS);
  const [open,setOpen]=useState(true);
  const unread=notifs.filter(n=>!n.read).length;
  const View=VIEWS[page]||Dashboard;

  const sections=[...new Set(NAV.map(n=>n.sec))];

  return (
    <div style={{display:"flex",height:"100vh",overflow:"hidden",background:"#f5f5f5"}}>
      {/* SIDEBAR */}
      <div style={{width:open?210:52,borderRight:"1px solid #e5e7eb",display:"flex",flexDirection:"column",background:"#fff",transition:"width .2s",flexShrink:0,overflow:"hidden"}}>
        {/* Logo */}
        <div style={{padding:"14px 12px",borderBottom:"1px solid #e5e7eb",display:"flex",alignItems:"center",gap:10}}>
          <div style={{width:30,height:30,borderRadius:8,background:G,display:"flex",alignItems:"center",justifyContent:"center",flexShrink:0}}>
            <i className="fa-solid fa-bolt" style={{fontSize:14,color:"#fff"}}/>
          </div>
          {open&&<div style={{flex:1,minWidth:0}}><div style={{fontSize:13,fontWeight:900,color:"#1f2937"}}>Calo Learning</div><div style={{fontSize:10,color:"#9ca3af"}}>TMS + LMS v2.0</div></div>}
          <button onClick={()=>setOpen(x=>!x)} style={{background:"none",border:"none",cursor:"pointer",color:"#9ca3af",fontSize:16,flexShrink:0,padding:2}}>
            <i className={`fa-solid ${open?"fa-angle-left":"fa-angle-right"}`}/>
          </button>
        </div>
        {/* Nav */}
        <div style={{flex:1,overflowY:"auto",padding:"6px 0"}}>
          {sections.map(sec=><div key={sec}>
            {open&&<div style={{fontSize:10,fontWeight:700,color:"#9ca3af",padding:"8px 14px 3px",textTransform:"uppercase",letterSpacing:".08em"}}>{sec}</div>}
            {NAV.filter(n=>n.sec===sec).map(n=>(
              <button key={n.id} onClick={()=>setPage(n.id)} style={{display:"flex",alignItems:"center",gap:9,padding:`8px ${open?14:12}px`,background:page===n.id?GS:"transparent",borderLeft:`3px solid ${page===n.id?G:"transparent"}`,border:"none",cursor:"pointer",color:page===n.id?G:"#6b7280",fontSize:13,fontWeight:page===n.id?700:400,width:"100%",whiteSpace:"nowrap",position:"relative"}}>
                <i className={`fa-solid ${n.icon}`} style={{fontSize:15,flexShrink:0}}/>
                {open&&<span style={{flex:1}}>{n.label}</span>}
                {n.id==="notifications"&&unread>0&&<span style={{minWidth:16,height:16,borderRadius:8,background:G,color:"#fff",fontSize:10,fontWeight:700,display:"flex",alignItems:"center",justifyContent:"center",padding:"0 4px"}}>{unread}</span>}
              </button>
            ))}
          </div>)}
        </div>
        {/* Role/Region */}
        <div style={{padding:"10px 10px",borderTop:"1px solid #e5e7eb"}}>
          <select value={role} onChange={e=>setRole(e.target.value)} style={{width:"100%",padding:"5px 8px",borderRadius:6,border:"1px solid #e5e7eb",fontSize:11,marginBottom:6,color:"#4a4a4a"}}>
            {ROLES.map(r=><option key={r}>{r}</option>)}
          </select>
          {open&&<select value={region} onChange={e=>setRegion(e.target.value)} style={{width:"100%",padding:"5px 8px",borderRadius:6,border:"1px solid #e5e7eb",fontSize:11,color:"#4a4a4a"}}>
            {REGIONS.filter(r=>r!=="All MPs").map(r=><option key={r}>{r}</option>)}
          </select>}
        </div>
      </div>
      {/* MAIN */}
      <div style={{flex:1,overflowY:"auto",padding:24}}>
        <View role={role} region={region} notifs={notifs} setNotifs={setNotifs}/>
      </div>
    </div>
  );
}

ReactDOM.createRoot(document.getElementById("root")).render(<App/>);
</script>
</body>
</html>
