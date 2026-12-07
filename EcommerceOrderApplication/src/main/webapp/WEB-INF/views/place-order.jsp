<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Place Your Order</title>

<style>
* {
	box-sizing: border-box;
	margin: 0;
	padding: 0;
}

body {
	min-height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 24px;
	font-family: "Segoe UI", Roboto, Arial, sans-serif;
	background: linear-gradient(135deg, #e0f2ef 0%, #f6f7fb 55%, #ffeae5 100%);
	color: #14213d;
}

.card {
	width: 100%;
	max-width: 560px;
	background: #fff;
	border-radius: 20px;
	padding: 40px;
	box-shadow: 0 24px 60px rgba(20, 33, 61, .12);
}

h1 {
	font-size: 14px;
	font-weight: 600;
	color: #0f766e;
	margin-bottom: 6px;
}

h2 {
	font-size: 28px;
	letter-spacing: -0.5px;
	margin-bottom: 28px;
}

.field {
	margin-bottom: 18px;
}

label {
	display: block;
	font-size: 14px;
	font-weight: 600;
	color: #5b6478;
	margin-bottom: 6px;
}

input[type="text"] {
	width: 100%;
	padding: 13px 14px;
	font-size: 16px;
	font-family: inherit;
	color: #14213d;
	border: 1.5px solid #e3e6ef;
	border-radius: 10px;
	background: #f6f7fb;
	transition: border-color .2s, background .2s, box-shadow .2s;
}

input[type="text"]:focus {
	outline: none;
	border-color: #0f766e;
	background: #fff;
	box-shadow: 0 0 0 4px #e0f2ef;
}

input[type="submit"] {
	width: 100%;
	margin-top: 8px;
	padding: 15px;
	font-size: 16px;
	font-weight: 700;
	font-family: inherit;
	color: #fff;
	background: #ff6b4a;
	border: none;
	border-radius: 12px;
	cursor: pointer;
	box-shadow: 0 8px 20px rgba(255, 107, 74, .3);
	transition: transform .15s, background .2s;
}

input[type="submit"]:hover {
	background: #f25834;
	transform: translateY(-2px);
}

input[type="submit"]:focus-visible {
	outline: 3px solid #14213d;
	outline-offset: 3px;
}

@media ( max-width : 480px) {
	.card {
		padding: 28px 22px;
	}
	h2 {
		font-size: 24px;
	}
}
</style>
</head>
<body>

	<div class="card">
		<h1>E-Commerce Order System</h1>
		<h2>Place Your Order</h2>

		<form action="place-order" method="post">
			<div class="field">
				<label for="customerName">Customer Name</label> <input type="text"
					id="customerName" name="customerName">
			</div>

			<div class="field">
				<label for="mobileNumber">Mobile Number</label> <input type="text"
					id="mobileNumber" name="mobileNumber">
			</div>

			<div class="field">
				<label for="productName">Product Name</label> <input type="text"
					id="productName" name="productName">
			</div>

			<div class="field">
				<label for="productQuantity">Product Quantity</label> <input
					type="text" id="productQuantity" name="productQuantity">
			</div>

			<div class="field">
				<label for="deliveryAddress">Delivery Address</label> <input
					type="text" id="deliveryAddress" name="deliveryAddress">
			</div>

			<input type="submit" value="Submit">
		</form>
	</div>

</body>
</html>
