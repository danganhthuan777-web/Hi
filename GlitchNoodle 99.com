<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>GlitchNoodle 99 Shop</title>

<style>

:root{
--primary:#a855f7;
--bg:#0f172a;
--card:#1e293b;
--text:#f8fafc;
}

body{
margin:0;
font-family:Arial;
background:var(--bg);
color:var(--text);
padding-bottom:80px;
}

/* POPUP */

.popup{
position:fixed;
top:0;
left:0;
width:100%;
height:100%;
background:rgba(0,0,0,0.8);
display:flex;
align-items:center;
justify-content:center;
z-index:999;
}

.popup-box{
background:#1e293b;
padding:25px;
border-radius:15px;
text-align:center;
max-width:320px;
}

.popup-box h2{
color:#a855f7;
margin-bottom:10px;
}

.popup-btn{
background:#a855f7;
border:none;
color:white;
padding:10px 20px;
border-radius:8px;
cursor:pointer;
margin-top:10px;
}

/* HEADER */

.header{
background:#1e293b;
padding:15px;
box-shadow:0 4px 10px rgba(0,0,0,0.3);
}

.logo img{
height:50px;
}

/* SEARCH */

.search-box{
padding:10px;
background:#020617;
}

.search{
width:100%;
padding:10px;
border-radius:8px;
border:none;
background:#334155;
color:white;
}

/* MENU GAME */

.game-menu{
display:flex;
gap:10px;
padding:10px;
background:#020617;
overflow:auto;
}

.game-btn{
background:#1e293b;
border:1px solid #334155;
color:white;
padding:8px 15px;
border-radius:8px;
cursor:pointer;
}

/* SHOP */

.shop{
padding:15px;
display:grid;
grid-template-columns:repeat(2,1fr);
gap:15px;
}

@media(min-width:768px){
.shop{
grid-template-columns:repeat(4,1fr);
}
}

.item{
background:#1e293b;
padding:12px;
border-radius:12px;
text-align:center;
border:1px solid #334155;
transition:0.2s;
}

.item:hover{
transform:translateY(-5px);
border-color:#a855f7;
}

.item img{
width:100%;
aspect-ratio:16/9;
object-fit:cover;
border-radius:10px;
}

.item h3{
font-size:15px;
margin:10px 0;
}

.price{
color:#a855f7;
font-weight:bold;
margin-bottom:10px;
}

.btn-group{
display:flex;
flex-direction:column;
gap:5px;
}

.buy-btn{
background:#a855f7;
border:none;
color:white;
padding:8px;
border-radius:8px;
cursor:pointer;
}

.cart-btn{
background:transparent;
border:1px solid #a855f7;
color:#a855f7;
padding:7px;
border-radius:8px;
cursor:pointer;
}

/* CART FLOAT */

.cart-float{
position:fixed;
bottom:20px;
right:20px;
background:#a855f7;
color:white;
padding:12px 20px;
border-radius:30px;
font-weight:bold;
cursor:pointer;
}

/* FOOTER */

.footer{
text-align:center;
padding:30px;
font-size:13px;
color:#64748b;
}

</style>
</head>

<body>

<!-- POPUP -->

<div class="popup" id="popup">

<div class="popup-box">

<h2>GLITCH NOODLE 99 SHOP</h2>

<p>
✔ Shop Roblox uy tín<br>
✔ Giao acc nhanh<br>
✔ Hỗ trợ 24/7<br>
✔ Không lừa đảo
</p>

<button class="popup-btn" onclick="closePopup()">Vào Shop</button>

</div>

</div>

<!-- HEADER -->

<div class="header">
<div class="logo">
<img src="https://i.postimg.cc/PfcypvB0/file-0000000096fc7208b291526940ac902f.png">
</div>
</div>

<!-- SEARCH -->

<div class="search-box">
<input type="text" id="searchInput" class="search" placeholder="Tìm sản phẩm..." onkeyup="filterProducts()">
</div>

<!-- MENU -->

<div class="game-menu">

<button class="game-btn" onclick="showGame('blox')">Blox Fruits</button>
<button class="game-btn" onclick="showGame('garden')">Grow A Garden</button>

</div>

<!-- BLOX FRUITS -->

<div class="shop game blox">

<div class="item" data-name="tiger">
<img src="https://i.postimg.cc/wvkd8GkZ/Polish-20260315-160213419.jpg">
<h3>ACC Blox Fruits Tiger</h3>
<p class="price">150.000đ</p>

<div class="btn-group">
<button class="buy-btn" onclick="buyNow()">MUA</button>
<button class="cart-btn" onclick="addCart()">Thêm giỏ</button>
</div>

</div>

<div class="item" data-name="robux 120h">
<img src="https://i.postimg.cc/Cxvz5kQW/Polish-20260316-065336766.jpg">
<h3>Robux 120 Giờ</h3>
<p class="price">50.000đ</p>

<div class="btn-group">
<button class="buy-btn" onclick="buyNow()">MUA</button>
<button class="cart-btn" onclick="addCart()">Thêm giỏ</button>
</div>

</div>

<div class="item" data-name="kitsune">
<img src="https://i.postimg.cc/Sxrkx4JQ/Polish-20260316-073351811.jpg">
<h3>Kitsune Fruit</h3>
<p class="price">300.000đ</p>

<div class="btn-group">
<button class="buy-btn" onclick="buyNow()">MUA</button>
<button class="cart-btn" onclick="addCart()">Thêm giỏ</button>
</div>

</div>

</div>

<!-- GARDEN -->

<div class="shop game garden" style="display:none">

<div class="item">
<img src="https://via.placeholder.com/400x200">
<h3>Hạt giống hiếm</h3>
<p class="price">30.000đ</p>
<button class="buy-btn">MUA</button>
</div>

<div class="item">
<img src="https://via.placeholder.com/400x200">
<h3>Pet Garden</h3>
<p class="price">60.000đ</p>
<button class="buy-btn">MUA</button>
</div>

</div>

<div class="cart-float">
🛒 <span id="cartCount">0</span>
</div>

<div class="footer">
© 2026 GlitchNoodle 99 Shop
</div>

<script>

let count=0;

function addCart(){
count++;
document.getElementById("cartCount").innerText=count;
}

function closePopup(){
document.getElementById("popup").style.display="none";
}

function showGame(game){

let sections=document.querySelectorAll(".game");

sections.forEach(sec=>{
sec.style.display="none";
});

document.querySelector("."+game).style.display="grid";

}

function filterProducts(){

let input=document.getElementById("searchInput").value.toLowerCase();

let items=document.querySelectorAll(".item");

items.forEach(item=>{

let name=item.getAttribute("data-name");

if(name && name.includes(input)){
item.style.display="";
}else{
item.style.display="none";
}

});

}

function buyNow(){
window.open("https://zalo.me","_blank");
}

</script>

</body>
</html>
