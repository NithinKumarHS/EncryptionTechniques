<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String output = (String)request.getAttribute("outputText");
    String error  = (String)request.getAttribute("error");
    String algo   = request.getParameter("algorithm");
    String mode   = request.getParameter("action");
    String input  = request.getParameter("inputText");
    String shift  = request.getParameter("shift");
    String key    = request.getParameter("key");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Result — Crypto Lab</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        :root{
            --bg1:#0f1020; --bg2:#1b1e35; --card:rgba(255,255,255,0.08);
            --text:#e6e6f0; --muted:#a7a7c2; --primary:#7c5cff; --primary-2:#5dd0ff;
            --accent:#ffd166; --danger:#ff5d7a; --ok:#36d399; --border:rgba(255,255,255,0.16);
            --shadow:0 10px 30px rgba(0,0,0,0.45);
        }
        [data-theme="light"]{
            --bg1:#f6f7fb; --bg2:#e9ecff; --card:rgba(255,255,255,0.9);
            --text:#1f2440; --muted:#5a628a; --primary:#5b6cff; --primary-2:#00b7ff;
            --accent:#ffb703; --danger:#e63946; --ok:#06d6a0; --border:rgba(0,0,0,0.12);
            --shadow:0 10px 30px rgba(31,36,64,0.15);
        }
        *{box-sizing:border-box}
        html,body{height:100%}
        body{
            margin:0; color:var(--text);
            background: radial-gradient(1200px 800px at 80% 20%, var(--bg2), var(--bg1));
            font-family: Inter, system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial, sans-serif;
        }
        .grid{display:grid; grid-template-columns:repeat(12,1fr); gap:24px; padding:24px; max-width:1200px; margin:0 auto;}
        .nav{grid-column:1/-1; display:flex; align-items:center; justify-content:space-between; margin-top:8px;}
        .brand{display:flex; align-items:center; gap:10px; font-weight:700}
        .logo{width:36px;height:36px;border-radius:12px;background:conic-gradient(from 220deg, var(--primary), var(--primary-2), var(--accent), var(--primary)); box-shadow:0 6px 20px rgba(124,92,255,0.35);}
        .theme-toggle{border:1px solid var(--border); background:var(--card); color:var(--text); padding:8px 12px;border-radius:12px; cursor:pointer; backdrop-filter: blur(10px);}
        .card{background:var(--card); border:1px solid var(--border); border-radius:20px; box-shadow:var(--shadow); backdrop-filter: blur(14px);}
        .left{grid-column:1/6; padding:28px; display:flex; flex-direction:column; gap:16px; min-height:540px;}
        .right{grid-column:6/-1; padding:28px; display:flex; flex-direction:column; gap:16px; min-height:540px;}
        @media (max-width:980px){ .left,.right{grid-column:1/-1} }
        h2{margin:0 0 6px 0}
        .subtitle{color:var(--muted); font-size:14px}
        .row{display:grid; gap:12px; grid-template-columns:1fr 1fr}
        .pill{display:inline-flex; align-items:center; gap:8px; padding:8px 10px; border-radius:10px; font-size:12px; border:1px dashed var(--border); color:var(--muted)}
        .btn{background:linear-gradient(135deg, var(--primary), var(--primary-2)); border:none; color:#fff; padding:10px 14px; border-radius:12px; font-weight:600; cursor:pointer; box-shadow:0 10px 20px rgba(124,92,255,0.35);}
        .btn.secondary{background:transparent; border:1px solid var(--border); color:var(--text); box-shadow:none;}
        .meta{display:flex; flex-wrap:wrap; gap:10px}
        .meta .item{border:1px solid var(--border); padding:8px 10px; border-radius:10px; font-size:12px; color:var(--muted)}
        .box{flex:1; border:1px solid var(--border); border-radius:16px; padding:16px; background:rgba(255,255,255,0.04); font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono", monospace; overflow:auto; white-space:pre-wrap; word-break:break-word;}
        .toolbar{display:flex; gap:10px; align-items:center; justify-content:space-between}
        .badge{display:inline-flex; align-items:center; gap:8px; font-size:12px; color:var(--ok); background:rgba(54,211,153,0.1); border:1px solid color-mix(in oklab, var(--ok) 35%, transparent); padding:8px 10px; border-radius:10px}
        .error{color:var(--danger)}
        .muted{color:var(--muted)}
    </style>
</head>
<body>
<div class="grid" id="app">
    <div class="nav">
        <div class="brand">
            <div class="logo"></div>
            <div>
                <div>Crypto Lab</div>
                <div class="subtitle">Result Viewer</div>
            </div>
        </div>
        <div style="display:flex; gap:12px; align-items:center">
            <button class="theme-toggle" id="themeBtn" type="button">Toggle Theme</button>
            <a href="index.jsp" class="btn secondary" style="text-decoration:none">Back</a>
        </div>
    </div>

    <!-- LEFT: SUMMARY -->
    <div class="card left">
        <div>
            <h2>Summary</h2>
            <div class="subtitle">Operation details and quick actions</div>
        </div>

        <div class="meta">
            <div class="item">Algorithm: <strong> <%= (algo==null?"?":algo) %> </strong></div>
            <div class="item">Mode: <strong> <%= (mode==null?"?":mode) %> </strong></div>
            <% if ("caesar".equals(algo)) { %>
                <div class="item">Shift: <strong><%= (shift==null?"0":shift) %></strong></div>
            <% } %>
            <% if ("mono".equals(algo)) { %>
                <div class="item">Key length: <strong><%= (key==null?0:key.length()) %></strong></div>
            <% } %>
            <div class="item">Input chars: <strong><%= (input==null?0:input.length()) %></strong></div>
            <div class="item">Output chars: <strong><%= (output==null?0:output.length()) %></strong></div>
        </div>

        <div class="row">
            <button class="btn" id="copyBtn" type="button">Copy Output</button>
            <button class="btn secondary" id="downloadBtn" type="button">Download .txt</button>
        </div>

        <% if (error != null) { %>
            <div class="error">Error: <%= error %></div>
        <% } else { %>
            <div class="badge" id="successBadge">Success • Ready to share</div>
        <% } %>

        <div class="pill">Tip: Use Back to tweak settings and re-run quickly.</div>
    </div>

    <!-- RIGHT: OUTPUT VIEWER -->
    <div class="card right">
        <div class="toolbar">
            <div>
                <div class="subtitle">Transformed Output</div>
            </div>
            <div class="muted">Monospace viewer preserves all characters</div>
        </div>
        <div class="box" id="outputBox"><%= (output==null?"":output) %></div>

        <div class="toolbar" style="margin-top:12px">
            <div class="subtitle">Original Input</div>
            <div class="muted">For reference</div>
        </div>
        <div class="box"><%= (input==null?"":input) %></div>
    </div>
</div>

<script>
    // Theme
    const root = document.documentElement;
    const themeBtn = document.getElementById('themeBtn');
    const storedTheme = localStorage.getItem('theme') || 'dark';
    if(storedTheme==='light') root.setAttribute('data-theme','light');
    themeBtn.addEventListener('click', ()=>{
        const cur = root.getAttribute('data-theme')==='light' ? 'dark' : 'light';
        root.setAttribute('data-theme', cur==='light'?'light':'dark');
        localStorage.setItem('theme', cur);
    });

    // Copy
    const copyBtn = document.getElementById('copyBtn');
    const outputBox = document.getElementById('outputBox');
    copyBtn.addEventListener('click', async ()=>{
        try{
            await navigator.clipboard.writeText(outputBox.textContent);
            copyBtn.textContent='Copied ✓';
            setTimeout(()=>copyBtn.textContent='Copy Output',1500);
        }catch(e){
            alert('Copy failed. Select text and press Ctrl/Cmd+C.');
        }
    });

    // Download
    const downloadBtn = document.getElementById('downloadBtn');
    downloadBtn.addEventListener('click', ()=>{
        const blob = new Blob([outputBox.textContent], {type:'text/plain;charset=utf-8'});
        const a = document.createElement('a');
        a.href = URL.createObjectURL(blob);
        const stamp = new Date().toISOString().replace(/[:.]/g,'-');
        a.download = 'crypto-output-' + stamp + '.txt';
        document.body.appendChild(a); a.click(); a.remove();
        setTimeout(()=>URL.revokeObjectURL(a.href), 1000);
    });

    // Simple confetti animation on success (no library)
    <% if (error == null) { %>
    (function confetti(){
        const N=24;
        for(let i=0;i<N;i++){
            const s=document.createElement('div');
            const size=6+Math.random()*6;
            s.style.position='fixed';
            s.style.width=size+'px';
            s.style.height=size+'px';
            s.style.left=(Math.random()*100)+'vw';
            s.style.top='-10px';
            s.style.background=['#7c5cff','#5dd0ff','#ffd166','#06d6a0','#ff5d7a'][Math.floor(Math.random()*5)];
            s.style.borderRadius='2px';
            s.style.opacity='0.9';
            s.style.transform='rotate('+(Math.random()*360)+'deg)';
            s.style.zIndex='9999';
            document.body.appendChild(s);
            const dur=1500+Math.random()*1200;
            s.animate(
                [{transform:'translateY(0) rotate(0deg)', opacity:1},
                 {transform:'translateY(100vh) rotate('+(180+Math.random()*180)+'deg)', opacity:0.6}],
                {duration:dur, easing:'cubic-bezier(.2,.6,.2,1)'}
            ).onfinish=()=>s.remove();
        }
    })();
    <% } %>
</script>
</body>
</html>
