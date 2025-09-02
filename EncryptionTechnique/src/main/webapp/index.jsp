<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Crypto Lab — Caesar & Monoalphabetic</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        :root{
            --bg1:#0f1020; --bg2:#1b1e35; --card:rgba(255,255,255,0.08);
            --text:#e6e6f0; --muted:#a7a7c2; --primary:#7c5cff; --primary-2:#5dd0ff;
            --accent:#ffd166; --danger:#ff5d7a; --ok:#36d399; --border:rgba(255,255,255,0.16);
            --shadow:0 10px 30px rgba(0,0,0,0.45);
        }
        [data-theme="light"]{
            --bg1:#f6f7fb; --bg2:#e9ecff; --card:#ffffff;
            --text:#1f2440; --muted:#5a628a; --primary:#5b6cff; --primary-2:#00b7ff;
            --accent:#ffb703; --danger:#e63946; --ok:#06d6a0; --border:rgba(0,0,0,0.12);
            --shadow:0 10px 30px rgba(31,36,64,0.08);
        }
        *{box-sizing:border-box}
        html,body{height:100%}
        body{
            margin:0; color:var(--text);
            background: radial-gradient(1100px 700px at 15% -10%, var(--bg2), var(--bg1));
            font-family: Inter, system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial, sans-serif;
        }
        .container{max-width:1200px; margin:0 auto; padding:24px}
        .header{display:flex; align-items:center; justify-content:space-between; gap:16px; margin-bottom:16px}
        .brand{display:flex; align-items:center; gap:12px}
        .logo{width:36px;height:36px;border-radius:12px;background:conic-gradient(from 220deg, var(--primary), var(--primary-2), var(--accent), var(--primary)); box-shadow:0 6px 20px rgba(124,92,255,0.35);}
        .subtitle{color:var(--muted); font-size:13px}
        .toolbar{display:flex; align-items:center; gap:10px; flex-wrap:wrap}

        .grid{display:grid; grid-template-columns:repeat(12,1fr); gap:24px}
        .card{
            background:var(--card); border:1px solid var(--border); border-radius:20px; box-shadow:var(--shadow);
            backdrop-filter: blur(12px);
        }
        .left{grid-column:1/8; padding:24px; display:flex; flex-direction:column; gap:18px; min-height:520px}
        .right{grid-column:8/13; padding:24px; display:flex; flex-direction:column; gap:16px; min-height:520px}
        @media (max-width: 1000px){ .left,.right{grid-column:1/-1} }

        h1{margin:0; font-size:28px}
        h2{margin:0; font-size:16px}
        .section-head{display:flex; align-items:center; justify-content:space-between; gap:12px}

        .row{display:grid; grid-template-columns:1fr 1fr; gap:16px}
        .row-3{display:grid; grid-template-columns:1fr 1fr 1fr; gap:16px}
        @media (max-width:720px){ .row, .row-3{grid-template-columns:1fr} }

        label{display:block; font-size:13px; color:var(--muted); margin:4px 0 6px}
        .input, .select, .textarea{
            width:100%; padding:12px 14px; border-radius:12px; border:1px solid var(--border);
            background:rgba(255,255,255,0.04); color:var(--text); font-size:14px; outline:none;
        }
        .textarea{min-height:160px; resize:vertical}
        .input:focus, .select:focus, .textarea:focus{ border-color:var(--primary); box-shadow:0 0 0 3px color-mix(in oklab, var(--primary) 22%, transparent) }

        .hint{font-size:12px; color:var(--muted)}
        .muted{color:var(--muted)}
        .counter{font-size:12px; color:var(--muted)}

        .btn{
            background:linear-gradient(135deg, var(--primary), var(--primary-2));
            color:#fff; border:none; padding:12px 16px; border-radius:12px; font-weight:600; cursor:pointer;
            box-shadow:0 10px 18px rgba(124,92,255,0.32); transition:transform .08s ease;
        }
        .btn:hover{transform:translateY(-1px)}
        .btn.secondary{background:transparent; color:var(--text); border:1px solid var(--border); box-shadow:none}
        .btn.ghost{background:transparent; color:var(--muted); border:1px dashed var(--border); box-shadow:none}

        .switch{
            display:inline-flex; align-items:center; gap:8px; padding:6px; border-radius:999px; border:1px solid var(--border);
            background:rgba(255,255,255,0.05);
        }
        .switch button{
            min-width:64px; padding:8px 10px; border-radius:999px; border:none; cursor:pointer; font-weight:600;
            background:transparent; color:var(--muted);
        }
        .switch button.active{ background:linear-gradient(135deg, var(--primary), var(--primary-2)); color:#fff; }

        .chips{display:flex; gap:8px; flex-wrap:wrap}
        .chip{font-size:11px; padding:6px 10px; border-radius:999px; border:1px solid var(--border); color:var(--muted); background:rgba(255,255,255,0.04)}

        .preview-box{
            flex:1; min-height:260px; border:1px solid var(--border); border-radius:16px; padding:14px; background:rgba(255,255,255,0.04);
            font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono", monospace;
            white-space:pre-wrap; word-break:break-word; overflow:auto;
        }

        .status{font-size:12px; color:var(--ok); border:1px solid color-mix(in oklab, var(--ok) 35%, transparent);
            background:rgba(54,211,153,0.10); padding:8px 10px; border-radius:10px; display:inline-flex; align-items:center; gap:8px}

        .error{color:var(--danger); font-size:12px; margin-top:6px}
        .hide{display:none}
    </style>
</head>
<body>
<div class="container" id="app">
    <div class="header">
        <div class="brand">
            <div class="logo"></div>
            <div>
                <div style="font-weight:700">Crypto Lab</div>
                <div class="subtitle">Caesar & Monoalphabetic — Pure Java backend</div>
            </div>
        </div>
        <div class="toolbar">
            <span class="chip">No built‑in crypto</span>
            <button id="themeBtn" class="btn secondary" type="button">Toggle Theme</button>
        </div>
    </div>

    <div class="grid">
        <!-- LEFT: FORM -->
        <div class="card left">
            <div class="section-head">
                <div>
                    <h1>Transform Text</h1>
                    <div class="subtitle">Choose algorithm and mode. Live preview for Caesar.</div>
                </div>
                <div class="switch" role="tablist" aria-label="Mode switch">
                    <button id="btnEnc" class="active" type="button" role="tab" aria-selected="true">Encrypt</button>
                    <button id="btnDec" type="button" role="tab" aria-selected="false">Decrypt</button>
                </div>
            </div>

            <form action="process" method="post" id="cryptoForm" novalidate>
                <input type="hidden" name="action" id="action" value="encrypt">

                <div class="row">
                    <div>
                        <label for="algorithm">Algorithm</label>
                        <select class="select" name="algorithm" id="algorithm">
                            <option value="caesar">Caesar Cipher</option>
                            <option value="mono">Monoalphabetic</option>
                        </select>
                    </div>
                    <div>
                        <label>&nbsp;</label>
                        <div class="chips">
                            <span class="chip">Preserves case</span>
                            <span class="chip">Keeps punctuation</span>
                        </div>
                    </div>
                </div>

                <div>
                    <label for="inputText">Text</label>
                    <textarea class="textarea" id="inputText" name="inputText" placeholder="Type or paste your message..." maxlength="8000" required></textarea>
                    <div style="display:flex; justify-content:space-between; align-items:center; margin-top:6px">
                        <div class="counter"><span id="charCount">0</span>/8000</div>
                        <button class="btn ghost" type="button" id="clearBtn">Clear</button>
                    </div>
                </div>

                <!-- Caesar options -->
                <div id="caesarFields">
                    <div class="row">
                        <div>
                            <label for="shift">Caesar Shift</label>
                            <input class="input" type="number" id="shift" name="shift" min="0" max="25" value="3">
                            <div class="hint">0–25. Use Arrow Up/Down to adjust quickly.</div>
                        </div>
                        <div>
                            <label>Tips</label>
                            <div class="chip">Try shift 13 (ROT13)</div>
                        </div>
                    </div>
                </div>

                <!-- Mono options -->
                <div id="monoFields" class="hide">
                    <div>
                        <label for="key">Monoalphabetic Key</label>
                        <input class="input" type="text" id="key" name="key" maxlength="26" placeholder="26 unique letters A–Z (e.g. QWERTY...)" autocomplete="off">
                        <div id="keyError" class="error hide">Key must be exactly 26 unique letters A–Z.</div>
                        <div style="margin-top:8px; display:flex; gap:8px; flex-wrap:wrap">
                            <button class="btn secondary" type="button" id="shuffleKey">Shuffle</button>
                            <button class="btn secondary" type="button" id="resetKey">Reset</button>
                        </div>
                    </div>
                </div>

                <div style="display:flex; gap:12px; margin-top:8px">
                    <button class="btn" type="submit">Run</button>
                    <button class="btn secondary" type="button" id="demoBtn">Demo text</button>
                </div>
            </form>
        </div>

        <!-- RIGHT: PREVIEW -->
        <div class="card right">
            <div style="display:flex; align-items:center; justify-content:space-between">
                <h2>Live Preview</h2>
                <span id="status" class="status">Ready</span>
            </div>
            <div id="preview" class="preview-box">Type message and adjust options to preview Caesar output. Mono preview after submit.</div>

            <div style="display:flex; justify-content:space-between; align-items:center; margin-top:8px">
                <div class="subtitle">Client preview (Caesar). Server computes final result on next screen.</div>
                <div class="chips">
                    <span class="chip">Light/Dark supported</span>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Theme
    const root = document.documentElement;
    const themeBtn = document.getElementById('themeBtn');
    const savedTheme = localStorage.getItem('theme') || 'dark';
    if(savedTheme==='light') root.setAttribute('data-theme','light');
    themeBtn.addEventListener('click', ()=>{
        const next = root.getAttribute('data-theme')==='light' ? 'dark' : 'light';
        root.setAttribute('data-theme', next==='light'?'light':'dark');
        localStorage.setItem('theme', next);
    });

    // Elements
    const inputText = document.getElementById('inputText');
    const charCount = document.getElementById('charCount');
    const algorithm = document.getElementById('algorithm');
    const caesarFields = document.getElementById('caesarFields');
    const monoFields = document.getElementById('monoFields');
    const shift = document.getElementById('shift');
    const key = document.getElementById('key');
    const keyError = document.getElementById('keyError');
    const preview = document.getElementById('preview');
    const statusEl = document.getElementById('status');
    const clearBtn = document.getElementById('clearBtn');
    const demoBtn = document.getElementById('demoBtn');
    const actionHidden = document.getElementById('action');
    const btnEnc = document.getElementById('btnEnc');
    const btnDec = document.getElementById('btnDec');

    // Mode switch (no overlap with selects)
    btnEnc.addEventListener('click', () => setMode('encrypt'));
    btnDec.addEventListener('click', () => setMode('decrypt'));
    function setMode(m){
        actionHidden.value = m;
        btnEnc.classList.toggle('active', m==='encrypt');
        btnDec.classList.toggle('active', m==='decrypt');
        flashStatus('Mode: '+m);
        updatePreview();
    }

    // Algorithm toggle
    algorithm.addEventListener('change', ()=>{
        const val = algorithm.value;
        if(val==='caesar'){ caesarFields.classList.remove('hide'); monoFields.classList.add('hide'); }
        else { caesarFields.classList.add('hide'); monoFields.classList.remove('hide'); }
        updatePreview();
    });

    // Live preview for Caesar only
    inputText.addEventListener('input', ()=>{ charCount.textContent = inputText.value.length; updatePreview(); });
    shift.addEventListener('input', updatePreview);

    function caesar(str, s, mode){
        s = ((s|0)%26+26)%26;
        if(mode==='decrypt') s = (26 - s)%26;
        let out='';
        for(let i=0;i<str.length;i++){
            const c=str.charCodeAt(i);
            if(c>=65 && c<=90){ out+=String.fromCharCode(65+((c-65+s)%26)); }
            else if(c>=97 && c<=122){ out+=String.fromCharCode(97+((c-97+s)%26)); }
            else out+=str[i];
        }
        return out;
    }
    function updatePreview(){
        if(algorithm.value==='caesar'){
            const s = parseInt(shift.value||'0',10);
            preview.textContent = caesar(inputText.value, isNaN(s)?0:s, actionHidden.value);
        }else{
            preview.textContent = 'Monoalphabetic preview will be shown on the result page.';
        }
    }

    // Mono key validation
    function isValidKey(k){
        if(!k || k.length!==26) return false;
        k = k.toUpperCase();
        const seen = new Set();
        for(let i=0;i<26;i++){
            const ch = k[i];
            if(ch<'A' || ch>'Z' || seen.has(ch)) return false;
            seen.add(ch);
        }
        return true;
    }
    key && key.addEventListener('input', ()=>{
        const ok = isValidKey(key.value);
        keyError.classList.toggle('hide', ok);
    });

    // Helpers
    clearBtn.addEventListener('click', ()=>{ inputText.value=''; charCount.textContent='0'; updatePreview(); });
    demoBtn.addEventListener('click', ()=>{
        inputText.value = "Meet me at the old bridge, 7pm. Bring 3 apples!";
        charCount.textContent = inputText.value.length;
        updatePreview();
        flashStatus('Demo text loaded');
    });

    document.getElementById('shuffleKey')?.addEventListener('click', ()=>{
        const arr = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split('');
        for(let i=arr.length-1;i>0;i--){ const j=(Math.random()*(i+1))|0; [arr[i],arr[j]]=[arr[j],arr[i]]; }
        key.value = arr.join(''); keyError.classList.add('hide'); flashStatus('Key shuffled');
    });
    document.getElementById('resetKey')?.addEventListener('click', ()=>{ key.value=''; keyError.classList.add('hide'); flashStatus('Key cleared'); });

    function flashStatus(msg){
        statusEl.textContent = msg;
        setTimeout(()=> statusEl.textContent='Ready', 1800);
    }

    // Init
    updatePreview();
</script>
</body>
</html>
