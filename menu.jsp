<html>
<head>
    <script src="jquery.js"></script>
 <style>

div{
    float: left;
    padding-right: 1%;
    padding-bottom: 1%;
    
} 
img{
    width: 300px;
    height: 300px;
  
}
h3{
    text-align: justify;
    font-style: italic;
}
button{
    margin-left: 100px;
}
.first{
    display: flex;
    flex-direction: row;
    justify-content: space-around;
    margin-left: 2px;
}
h3,h4{
    margin-top: 10px;
    margin-bottom: 10px;
    text-align: center;
}
img:hover{
    box-shadow: 10px 10px 10px rgba(0,0,0,0.5);
    width:280px;
    height:280px;

}
h1{
    font-size: 70px;
   margin-top: 5px;
   color:white;
   background-color: rgba(0,0,0,0.5);
   text-align: center;
   margin-bottom: 5px;
}
.cart-button {
            position: absolute;
            top: 6%;
            right: 20px;
            transform: translateY(-50%);
            background-color: #ff6b6b;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            z-index: 999;
        }
        .cart-button:hover {
            background-color: #ff6b6b;
        }
        .home-button {
            position: absolute;
            top: 6%;
            left: 0%;
            transform: translateY(-50%);
            background-color: #ff6b6b;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            z-index: 999;
        }
        .home-button:hover {
            background-color: #ff6b6b;
        }

 </style>
</head>
<body >
    <form id="f1" action="a1.jsp" method="POST">
        <input type="hidden" id="t1" name="t1" value="">
        <input type="hidden" id="t2" name="t2" value="">
        
    </form>
    <h1>GAME OF MILKSHAKES</h1>
    <a href="atc1.jsp"><button class="cart-button">CART PAGE</button></a>
    <button class="home-button" onclick="window.location.href='index1.jsp'">BACK TO HOME</button>
    <div class="first">
    <div class="rr">
    <img src="chocolate.jpg">
    <h3>Chocolate milkshake</h3>
    <h4>Price = RS 100.00</h4>
    <button class="cart" data-ff="Chocolate milkshake" data-cc="100">ADD TO CART</button>
    </div>
    <div class="rr">
        <img src="strawberry-milkshake1.jpg">
        <h3>Strawberry milkshake</h3>
        <h4>Price = RS 80.00</h4>
        <button class="cart" data-ff="Strawberry-milkshake" data-cc="80">ADD TO CART</button>
    </div>
<div class="rr">
    <img src="orea1.jpg">
    <h3>Orea milkshake</h3>
    <h4>Price = RS 180.00</h4>
   <button class="cart" data-ff="Orea1 milkshake" data-cc="180">ADD TO CART</button>
</div>
<div class="rr">
    <img src="white russian.jpg">
    <h3>White-russian milkshake</h3>
    <h4>Price =RS 90.00</h4>
   <button class="cart" data-ff="White-russian milkshake" data-cc="90">ADD TO CART</button>
   </div>

<div class="rr">
    <img src="Boozy-Peppermint-jpg.jpg">
    <h3>Peppermint milkshake</h3>
    <h4>Price = 90.00</h4>
    <button class="cart" data-ff="Boozy-Peppermint milkshake" data-cc="90">ADD TO CART</button>
    </div>
</div>
<div class="first">
<div class="rr">
    <img src="chocalatestrawberry.jpg">
    <h3>Chocolate-strawberry milkshake</h3>
    <h4>Price = RS 130.00</h4>
    <button class="cart" data-ff="Chocolate-strawberry milkshake" data-cc="130">ADD TO CART</button>
</div>
<div class="rr">
    <img src="mango.jpg">
    <h3>Mango milkshake</h3>
    <h4>Price = RS 60.00</h4>
    <button class="cart" data-ff="Mango milkshake" data-cc="60">ADD TO CART</button>
</div>
<div class="rr">
    <img src="chocolate banana.jpg">
    <h3>Chocolate-banana milkshake</h3>
    <h4>Price = RS 120.00</h4>
    <button class="cart" data-ff="Chocolate-banana milkshake" data-cc="120">ADD TO CART</button>
</div>
<div class="rr">
    <img src="cherry.jpg">
    <h3>cherry milkshake</h3>
    <h4>Price = RS 110.00</h4>
    <button class="cart" data-ff="Cherry milkshake" data-cc="110">ADD TO CART</button>
</div>
<div class="rr">
    <img src="chocolate-custard-milkshake.jpg">
    <h3>Chocolate-custard milkshake</h3>
    <h4>Price = RS 130.00</h4>
    <button class="cart" data-ff="Chocolate-custard milkshake" data-cc="130">ADD TO CART</button>
</div></div>
<div class="first">
<div class="rr6">
    <img src="coffee-milkshake-square.jpg">
    <h3>Coffee  milkshake</h3>
    <h4>Price = RS 150.00</h4>
    <button class="cart" data-ff="Coffee milkshake" data-cc="150">ADD TO CART</button>
</div>
<div class="rr">
    <img src="cotton-candy-milkshakes2587.jpg">
    <h3>Cotton-candy milkshake</h3>
    <h4>Price = RS 130.00</h4>
   <button class="cart" data-ff="Cotton-candy milkshake" data-cc="130">ADD TO CART</button>
   </div>
<div class="rr">
    <img src="frozen-white-chocolate-milkshake-1.jpg">
    <h3>Frozen-chocolate milkshake</h3>
    <h4>Price = RS 110.00</h4>
     <button class="cart" data-ff="Frozen-chocolate milkshake" data-cc="110">ADD TO CART</button>
</div>
<div class="rr">
    <img src="Morning-Matcha-Milkshake-2.jpg">
    <h3>Mint milkshake</h3>
    <h4>Price = RS 70.00</h4>
    <button class="cart" data-ff="Mint milkshake" data-cc="70">ADD TO CART</button>
</div>
<div class="rr">
    <img src="icecreamstra.jpg">
    <h3>Iceceram-strawberry milkshake</h3>
    <h4>Price = RS 160.00</h4>
    <button class="cart" data-ff="Iceceram-strawberry milkshake" data-cc="160">ADD TO CART</button>
    </div>
</div>
<div class="first">
    <div class="rr">
        <img src="orange.jpeg">
        <h3>Orange  milkshake</h3>
        <h4>Price = RS 70.00</h4>
        <button class="cart" data-ff="Orange milkshake" data-cc="170">ADD TO CART</button>
    </div>
    <div class="rr">
        <img src="blueberry.jpg">
        <h3>Blueberry milkshake</h3>
        <h4>Price = RS 140.00</h4>
       <button class="cart" data-ff="Blueberry milkshake" data-cc="140">ADD TO CART</button>
    </div>
    <div class="rr">
        <img src="kitkatmilkshake.jpg">
        <h3>Kitkat milkshake</h3>
        <h4>Price = RS 120.00</h4>
       <button class="cart" data-ff="Kitkat milkshake" data-cc="120">ADD TO CART</button>
    </div>
    <div class="rr">
        <img src="applepie.webp">
        <h3>Apple milkshake</h3>
        <h4>Price = RS 120.00</h4>
      <button class="cart" data-ff="Apple milkshake" data-cc="120">ADD TO CART</button>
    </div>
    <div class="rr">
        <img src="butterscotch.jpeg">
        <h3>Butterscotch milkshake</h3>
        <h4>Price = RS 140.00</h4>
        <button class="cart" data-ff="Butterscotch milkshake" data-cc="140">ADD TO CART</button>
        </div>
    </div>
    <script>
        $(document).ready(function() {
            $(document).on('click', '.cart', function() {
                var a = $(this).data('ff');
                var b = $(this).data('cc');
                $("#t1").val(a);
                $("#t2").val(b);
                $("#f1").submit();
            });
        });
</script>
</body></html>