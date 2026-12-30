<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>LectLive Score</title>
<style>
*{margin:0;padding:0;box-sizing:border-box;font-family:Arial,sans-serif}
body{background:#f2f2f2;color:#111}
header{background:#0a7a2e;color:#fff;text-align:center;padding:18px;font-size:24px;font-weight:bold}
#newsAlert{display:none;background:#ffcc00;color:#000;padding:12px;text-align:center;font-weight:bold}
#newsAlert button{float:right;border:none;background:#000;color:#fff;padding:4px 8px;border-radius:5px}
.section{background:#fff;margin:12px;padding:15px;border-radius:10px}
.section h2{font-size:19px;margin-bottom:10px;color:#0a7a2e}
.match{display:flex;justify-content:space-between;padding:10px 0;border-bottom:1px solid #eee}
.locked{position:relative}
.lockedContent{filter:blur(5px);user-select:none}
.lockBox{text-align:center;padding:15px}
.lockBox button,.payBtn{background:#0a7a2e;color:#fff;border:none;padding:12px 18px;border-radius:8px;font-size:16px;width:100%;margin-top:8px}
.mtn{background:#ffcc00;color:#000}
.airtel{background:#e60000}
.ad{background:#ddd;margin:12px;padding:20px;text-align:center;border-radius:10px;color:#555}
input{width:100%;padding:12px;margin:8px 0;border:1px solid #ccc;border-radius:8px}
.goal{background:#ffecec;padding:10px;border-radius:8px;margin-top:8px}
</style>
</head>
<body>

<div id="newsAlert">🔥 NEWS: Arsenal vs Man City today 10PM! <button onclick="closeNews()">X</button></div>

<header>⚽ LectLive Score</header>

<div class="section">
<h2>✅ Yesterday's Results - FREE</h2>
<div class="match"><span>Arsenal</span><b>2 - 1</b><span>Chelsea</span></div>
<div class="match"><span>Man City</span><b>3 - 0</b><span>Liverpool</span></div>
<div class="match"><span>KCCA</span><b>1 - 1</b><span>SC Villa</span></div>
<div class="goal">⚽ GOAL ALERT: Arsenal scored! <br><small>Free users get this 5 min late. Paid users get it now-now.</small></div>
</div>

<div class="ad">Advertisement<br>Google AdSense - money here 💰</div>

<div class="section locked" id="predSection">
<h2>🔒 Today's Predictions - PAY FIRST</h2>
<div id="lockedContent">
<div class="match"><span>Real Madrid vs Barca</span><b>2-1</b></div>
<div class="match"><span>PSG vs Bayern</span><b>1-1</b></div>
<div class="match"><span>Inter vs Milan</span><b>Over 2.5</b></div>
</div>
<div class="lockBox" id="lockBox">
<p>Pay UGX 2,000 to unlock</p>
<input id="phone" placeholder="Enter MTN / Airtel number e.g. 0755...">
<button class="payBtn mtn" onclick="pay('MTN')">Pay with MTN MoMo</button>
<button class="payBtn airtel" onclick="pay('Airtel')">Pay with Airtel Money</button>
<p id="payMsg" style="margin-top:10px;font-weight:bold"></p>
</div>
</div>

<div class="section">
<h2>📰 News</h2>
<p><b>Transfer news:</b> Man United wants new striker...</p>
<p style="margin-top:8px"><b>Injury news:</b> Saka is back for Arsenal...</p>
</div>

<script>
setTimeout(function(){document.getElementById('newsAlert').style.display='block'},2000);
function closeNews(){document.getElementById('newsAlert').style.display='none'}
function pay(method){
var phone=document.getElementById('phone').value;
if(phone.length<10){alert('Put your phone number');return}
document.getElementById('payMsg').innerText='Waiting for '+method+' confirmation on '+phone+'...';
setTimeout(function(){
document.getElementById('payMsg').innerText='✅ Payment confirmed! Predictions unlocked!';
document.getElementById('lockedContent').style.filter='none';
document.getElementById('lockBox').style.display='none';
localStorage.setItem('paid','yes');
},3000);
}
if(localStorage.getItem('paid')=='yes'){
document.getElementById('lockedContent').style.filter='none';
document.getElementById('lockBox').style.display='none';
}
</script>

</body>
</html>