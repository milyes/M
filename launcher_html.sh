#!/data/data/com.termux/files/usr/bin/bash
# Z-CORE_3900 NATIVE LAUNCHER - 100% OFFLINE
HTML="paranormal_dashboard.html"

cat > "$HTML" << 'EOF_HTML'
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<title>Z-CORE_3900 Dashboard Paranormal</title>
<style>
body{background:#000;color:#0ff;font-family:monospace;padding:15px}
h1{color:#ff4444}
button{background:#ff4444;color:#000;border:0;padding:10px;font-weight:bold;cursor:pointer}
table{width:100%;border-collapse:collapse;margin-top:15px}
th,td{border:1px solid #0ff;padding:6px;font-size:12px}
th{background:#111}
.alert-rouge{color:#ff4444;font-weight:bold}
canvas{background:#111;border:1px solid #0ff;width:100%;height:200px;margin:15px 0}
</style>
</head>
<body>
<h1>Z-CORE_3900 Dashboard Paranormal</h1>
<p>Analyse logs 2025-09-22 21:13-21:15 | Mode: 100% LOCAL</p>
<button onclick="exportJSON()">EXPORT Z-CORE JSON</button>
<h2>Corrélation EMF ↔ Camera</h2>
<canvas id="c"></canvas>
<h2>Tableau Alertes</h2>
<table id="t"><tr><th>Time</th><th>Sensor</th><th>Value</th><th>Level</th></tr></table>
<script>
const logs=[{"timestamp":"2025-09-22 21:13:55","sensor":"energy","value":9.93},{"timestamp":"2025-09-22 21:13:55","sensor":"emf","value":7.3},{"timestamp":"2025-09-22 21:13:56","sensor":"camera-movement","value":22869},{"timestamp":"2025-09-22 21:14:22","sensor":"emf","value":8.58},{"timestamp":"2025-09-22 21:14:22","sensor":"camera-movement","value":143471},{"timestamp":"2025-09-22 21:14:33","sensor":"energy","value":9.32},{"timestamp":"2025-09-22 21:14:33","sensor":"emf","value":9.32},{"timestamp":"2025-09-22 21:14:33","sensor":"camera-movement","value":225599},{"timestamp":"2025-09-22 21:14:37","sensor":"camera-movement","value":274487},{"timestamp":"2025-09-22 21:15:49","sensor":"emf","value":10.0}];
let t=document.getElementById('t');
logs.forEach(l=>{let lvl=(l.sensor=="emf"&&l.value>8)||(l.sensor=="camera-movement"&&l.value>100000)?'<span class="alert-rouge">ROUGE</span>':'OK';t.innerHTML+=`<tr><td>${l.timestamp}</td><td>${l.sensor}</td><td>${l.value}</td><td>${lvl}</td></tr>`});
// CANVAS NATIF SANS CHART.JS
let ctx=document.getElementById('c').getContext('2d');
ctx.strokeStyle='red';ctx.beginPath();
logs.filter(l=>l.sensor=='emf').forEach((l,i)=>ctx.lineTo(i*10,l.value*10));ctx.stroke();
ctx.strokeStyle='cyan';ctx.beginPath();
logs.filter(l=>l.sensor=='camera-movement').forEach((l,i)=>ctx.lineTo(i*10,l.value/10000));ctx.stroke();
function exportJSON(){let b=new Blob([JSON.stringify(logs)],{type:"application/json"});let a=document.createElement('a');a.href=URL.createObjectURL(b);a.download="zcore_20250922.json";a.click()}
</script>
</body>
</html>
EOF_HTML

echo "Z-CORE_3900: Dashboard généré"
if command -v termux-open &> /dev/null; then termux-open "$HTML"
elif command -v xdg-open &> /dev/null; then xdg-open "$HTML"
else echo "Ouvrez $HTML manuellement"
fi
