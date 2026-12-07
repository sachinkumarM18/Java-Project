<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>E-Commerce Order System</title>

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
	padding: 48px 40px;
	text-align: center;
	box-shadow: 0 24px 60px rgba(20, 33, 61, .12);
}

.logo {
	width: 64px;
	height: 64px;
	margin: 0 auto 24px;
	border-radius: 18px;
	background: #0f766e;
	color: #fff;
	display: grid;
	place-items: center;
}

h1 {
	font-size: 30px;
	line-height: 1.2;
	letter-spacing: -0.5px;
	margin-bottom: 10px;
}

h3 {
	font-size: 17px;
	font-weight: 500;
	color: #5b6478;
	margin-bottom: 32px;
}

.btn {
	display: block;
	padding: 16px;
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
	margin-bottom: 14px;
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
		padding: 36px 24px;
	}
	h1 {
		font-size: 24px;
	}
}
</style>
</head>
<body>

	<div class="card">
		<div class="logo">
			<svg width="32" height="32" viewBox="0 0 24 24" fill="none"
				stroke="currentColor" stroke-width="2" stroke-linecap="round"
				stroke-linejoin="round">
				<path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z" />
				<path d="M3 6h18" />
				<path d="M16 10a4 4 0 0 1-8 0" />
			</svg>
		</div>

		<h1>Welcome to E-Commerce Order System</h1>

		<h3>What would you like to do?</h3>

		<a class="btn btn-primary" href="place-order">Place New Order</a> <a
			class="btn btn-outline" href="track-order">Track Existing Order</a>
	</div>

</body>
</html>
