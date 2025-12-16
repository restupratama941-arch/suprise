<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Surprise Full Screen &#10084;</title>

<style>
body{
    margin:0;
    height:100vh;
    background:linear-gradient(180deg,#ffe6eb,#ffd1dc);
    display:flex;
    justify-content:center;
    align-items:center;
    font-family:"Segoe UI Emoji","Apple Color Emoji",Arial,sans-serif;
    overflow:hidden;
    position:relative;
}

/* BOX MASUK */
.box{
    background:white;
    width:90%;
    max-width:400px;
    padding:30px;
    border-radius:18px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,0.25);
    animation:boxIn 2s ease;
    z-index:20;
}

@keyframes boxIn{
    0%{opacity:0; transform:translateY(60px) scale(0.95);}
    100%{opacity:1; transform:translateY(0) scale(1);}
}

h2{color:#ff5c8a; margin-bottom:10px;}

/* FOTO DENYUT HALUS */
img{
    width:180px;
    height:180px;
    object-fit:cover;
    border-radius:16px;
    margin:15px 0;
    animation:pulse 5s ease-in-out infinite;
}

@keyframes pulse{
    0%,100%{transform:scale(1);}
    50%{transform:scale(1.06);}
}

p{
    color:#555;
    min-height:60px;
    font-size:16px;
}

/* tombol */
button{
    margin-top:18px;
    padding:12px 30px;
    border:none;
    border-radius:10px;
    background:#ff5c8a;
    color:white;
    font-size:16px;
    cursor:pointer;
    z-index:20;
    position:relative;
}

button:hover{background:#ff3f75;}

/* LOVE HUJAN FULL LAYAR */
.love{
    position:fixed;
    top:-30px;
    font-size:20px;
    animation:fall linear forwards;
    opacity:0.9;
}

@keyframes fall{
    0%{transform:translateY(0) scale(0.8); opacity:1;}
    100%{transform:translateY(120vh) scale(1.5); opacity:0;}
}

/* PESAN AKHIR BESAR + GLOW */
.final-love{
    font-size:44px;
    font-weight:bold;
    color:#ff3f75;
    text-shadow:0 0 10px #ff80aa,0 0 20px #ff80aa,0 0 30px #ff3f75;
    animation:lovePop 2s ease infinite;
}

@keyframes lovePop{
    0%{transform:scale(0.9); opacity:0.7;}
    50%{transform:scale(1.2); opacity:1;}
    100%{transform:scale(0.9); opacity:0.7;}
}
</style>
</head>

<body>

<div class="box">
    <h2>HAI SAYANGGG &#129505;</h2>
    <img src="img 4.jpeg">
    <p id="pesan"></p>
    <button onclick="next()">Lanjut</button>
</div>

<audio id="musik" loop>
    <source src="lagu.mp3" type="audio/mpeg">
</audio>

<script>
let teks = [
    "ALOO SAYANGGKUUU HAHAHHAA",
    "aku bikin ini buat kamuuu",
    "LUCUU KAN SAYANGGG??",
    "AKU SAYANGG SAMA KAMUUUU",
    "semoga kita barengg teruss",
    "I LOVE U &#10084;"
];

let i = 0;

function next(){
    const p = document.getElementById("pesan");
    const musik = document.getElementById("musik");

    if(i === 0){
        musik.play();
        startLoveRain(); // hujan mulai
    }

    if(i < teks.length){
        typeText(teks[i]);
        i++;
    }
}

/* efek ketik + pesan terakhir besar */
function typeText(text){
    const p = document.getElementById("pesan");
    p.className = "";

    if(text === "I LOVE U &#10084;"){
        p.classList.add("final-love");
        p.innerHTML = text;
        return;
    }

    p.innerHTML = "";
    let j = 0;
    let typing = setInterval(()=>{
        if(j < text.length){
            p.innerHTML += text[j];
            j++;
        }else{
            clearInterval(typing);
        }
    },70);
}

/* HUJAN LOVE FULL SCREEN */
function startLoveRain(){
    setInterval(()=>{
        for(let k=0;k<8;k++){ // love per gelombang
            let love = document.createElement("div");
            love.className = "love";
            love.innerHTML = "&#10084;";
            love.style.left = Math.random()*100+"vw";
            love.style.fontSize = (Math.random()*14 + 18)+"px";
            love.style.animationDuration = (Math.random()*5 + 6)+"s";
            document.body.appendChild(love);

            setTimeout(()=>love.remove(),11000);
        }
    },200); // lebih rapat = lebih banyak
}
</script>

</body>
</html>
