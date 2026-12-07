<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Order Details</title>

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
	font-size: 28px;
	letter-spacing: -0.5px;
	margin-bottom: 8px;
}

h3 {
	font-size: 16px;
	font-weight: 500;
	color: #0f766e;
	margin-bottom: 24px;
}

.row {
	display: flex;
	justify-content: space-between;
	gap: 16px;
	padding: 14px 0;
	border-bottom: 1px solid #e3e6ef;
}

.row:last-of-type {
	border-bottom: none;
}

.label {
	color: #5b6478;
	font-weight: 500;
}

.value {
	font-weight: 700;
	text-align: right;
	word-break: break-word;
}

.status {
	background: #e0f2ef;
	color: #0b5a54;
	padding: 4px 14px;
	border-radius: 999px;
}

.actions {
	margin-top: 28px;
	display: grid;
	gap: 12px;
}

.btn {
	display: block;
	text-align: center;
	padding: 14px;
	border-radius: 12px;
	font-size: 16px;
	font-weight: 700;
	text-decoration: none;
	transition: transform .15s, background .2s, color .2s;
}

.btn:hover {
	transform: translateY(-2px);
}

.btn:focus-visible {
	outline: 3px solid #ff6b4a;
	outline-offset: 3px;
}

.btn-primary {
	background: #ff6b4a;
	color: #fff;
	box-shadow: 0 8px 20px rgba(255, 107, 74, .3);
}

.btn-primary:hover {
	background: #f25834;
}

.btn-outline {
	border: 2px solid #14213d;
	color: #14213d;
}

.btn-outline:hover {
	background: #14213d;
	color: #fff;
}

@media ( max-width : 480px) {
	.card {
		padding: 28px 22px;
	}
	.row {
		flex-direction: column;
		gap: 2px;
	}
	.value {
		text-align: left;
	}
}
</style>
</head>
<body>

	<div class="card">
		<h1>Order Details</h1>

		<h3>${message}</h3>

		<div class="row">
			<span class="label">Order ID</span> <span class="value">${order.orderId}</span>
		</div>
		<div class="row">
			<span class="label">Customer Name</span> <span class="value">${order.customerName}</span>
		</div>
		<div class="row">
			<span class="label">Product Name</span> <span class="value">${order.productName}</span>
		</div>
		<div class="row">
			<span class="label">Quantity</span> <span class="value">${order.productQuantity}</span>
		</div>
		<div class="row">
			<span class="label">Order Date</span> <span class="value">${order.orderDate}</span>
		</div>
		<div class="row">
			<span class="label">Current Status</span> <span class="value"><span
				class="status">${order.orderStatus}</span></span>
		</div>

		<div class="actions">
			<a class="btn btn-primary"
				href="${pageContext.request.contextPath}/track-order">Search
				Another Order</a> <a class="btn btn-outline"
				href="${pageContext.request.contextPath}/">Back to Home</a>
		</div>
	</div>

</body>
</html>
