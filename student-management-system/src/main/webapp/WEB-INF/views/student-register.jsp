<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Student Registration</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;600;700;800&display=swap"
	rel="stylesheet">

<style>
:root {
	--ink: #11224e;
	--ink-soft: #46557d;
	--brand: #2f5bea;
	--brand-dark: #2447c4;
	--brand-tint: #e8eeff;
	--accent: #12b39a;
	--paper: #f4f6fb;
	--line: #dfe5f2;
	--danger: #d6335b;
}

*, *::before, *::after {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: 'Manrope', 'Segoe UI', Arial, sans-serif;
	color: var(--ink);
	background: var(--paper);
	line-height: 1.6;
	-webkit-font-smoothing: antialiased;
}

h1, h2 {
	line-height: 1.2;
	margin: 0 0 .5em;
	letter-spacing: -.02em;
}

p {
	margin: 0 0 1em;
	color: var(--ink-soft);
}

:focus-visible {
	outline: 3px solid var(--accent);
	outline-offset: 2px;
}

/* ---------- Error popup (shown by the scriptlet below) ---------- */
#errorPopup {
	position: fixed;
	top: 20px;
	right: 20px;
	max-width: calc(100vw - 40px);
	background: var(--danger);
	color: #fff;
	padding: 14px 20px;
	border-radius: 10px;
	font-weight: 700;
	font-size: 14px;
	box-shadow: 0 8px 24px rgba(17, 34, 78, .25);
	z-index: 1000;
}

/* ---------- Layout ---------- */
.landing {
	display: grid;
	grid-template-columns: 1.1fr 1fr;
	min-height: 100vh;
}

/* ---------- Left panel ---------- */
.landing-intro {
	background: var(--ink);
	color: #fff;
	padding: 64px clamp(32px, 6vw, 96px);
	display: flex;
	flex-direction: column;
	justify-content: space-between;
	position: relative;
	overflow: hidden;
}

.landing-intro::before {
	content: "";
	position: absolute;
	inset: 0;
	background: repeating-linear-gradient(to bottom, transparent 0 47px, rgba(255, 255,
		255, .06) 47px 48px);
	pointer-events: none;
}

.landing-intro>* {
	position: relative;
}

.brand {
	display: flex;
	align-items: center;
	gap: 12px;
	font-weight: 800;
	font-size: 18px;
}

.brand-mark {
	width: 40px;
	height: 40px;
	border-radius: 10px;
	background: var(--accent);
	color: var(--ink);
	display: grid;
	place-items: center;
}

.landing-intro h1 {
	font-size: clamp(34px, 4.6vw, 54px);
	font-weight: 800;
	max-width: 14ch;
	margin-bottom: 20px;
}

.landing-intro p {
	color: #b9c5e6;
	font-size: 18px;
	max-width: 42ch;
	margin: 0;
}

.landing-intro small {
	color: #8796c0;
}

/* ---------- Right panel ---------- */
.landing-actions {
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 48px 24px;
}

.card {
	width: 100%;
	max-width: 520px;
	background: #fff;
	border: 1px solid var(--line);
	border-radius: 12px;
	box-shadow: 0 10px 30px rgba(17, 34, 78, .08);
	padding: 32px;
}

.card h2 {
	font-size: 26px;
}

/* ---------- Form ---------- */
form {
	margin-top: 24px;
}

.form-row {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 16px;
}

.form-group {
	margin-bottom: 18px;
}

.form-group label {
	display: block;
	font-weight: 600;
	font-size: 14px;
	margin-bottom: 6px;
}

.form-control {
	width: 100%;
	padding: 13px 14px;
	font: 500 15px 'Manrope', sans-serif;
	color: var(--ink);
	background: #fff;
	border: 1.5px solid var(--line);
	border-radius: 10px;
	transition: border-color .15s, box-shadow .15s;
}

.form-control:focus {
	outline: none;
	border-color: var(--brand);
	box-shadow: 0 0 0 4px var(--brand-tint);
}

/* ---------- Button & links ---------- */
.btn {
	display: flex;
	align-items: center;
	justify-content: center;
	width: 100%;
	margin-top: 6px;
	padding: 14px 22px;
	font: 700 15px/1 'Manrope', sans-serif;
	border: 2px solid transparent;
	border-radius: 10px;
	cursor: pointer;
	transition: background .15s;
}

.btn-primary {
	background: var(--brand);
	color: #fff;
}

.btn-primary:hover {
	background: var(--brand-dark);
}

.switch-link {
	margin: 24px 0 0;
	text-align: center;
	font-size: 14px;
}

.switch-link a {
	font-weight: 700;
	color: var(--brand);
	text-decoration: none;
}

.switch-link a:hover {
	text-decoration: underline;
}

.switch-link .home {
	display: block;
	margin-top: 8px;
}

/* ---------- Mobile ---------- */
@media ( max-width : 860px) {
	.landing {
		grid-template-columns: 1fr;
		min-height: 0;
	}
	.landing-intro {
		padding: 40px 28px 48px;
		gap: 40px;
	}
}

@media ( max-width : 520px) {
	.form-row {
		grid-template-columns: 1fr;
		gap: 0;
	}
	.card {
		padding: 24px;
	}
}

@media ( prefers-reduced-motion : reduce) {
	* {
		transition: none !important;
	}
}
</style>
</head>

<body>

	<%
	String errorMessage = (String) request.getAttribute("errorMessage");

	if (errorMessage != null) {
	%>
	<div id="errorPopup" role="alert">
		<%=errorMessage%>
	</div>

	<script>
		setTimeout(function() {
			document.getElementById("errorPopup").style.display = "none";
		}, 2000);
	</script>
	<%
	}
	%>

	<main class="landing">

		<section class="landing-intro">
			<div class="brand">
				<span class="brand-mark" aria-hidden="true"> <svg width="22"
						height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor"
						stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
						<path d="M22 10L12 5 2 10l10 5 10-5z" />
						<path d="M6 12v5c3 2 9 2 12 0v-5" />
					</svg>
				</span> Student Portal
			</div>

			<div>
				<h1>Create your student account</h1>
				<p>Fill in your details and we will give you a temporary
					password to sign in.</p>
			</div>

			<small>&copy; Student Management System</small>
		</section>

		<section class="landing-actions">
			<div class="card">
				<h2>Student registration</h2>
				<p>All fields are required.</p>

				<form action="${pageContext.request.contextPath}/register"
					method="post">

					<div class="form-group">
						<label for="studentName">Student name</label> <input
							class="form-control" type="text" id="studentName"
							name="studentName" placeholder="Full name" required>
					</div>

					<div class="form-group">
						<label for="email">Email</label> <input class="form-control"
							type="email" id="email" name="email"
							placeholder="you@example.com" required>
					</div>

					<div class="form-group">
						<label for="mobileNumber">Mobile number</label> <input
							class="form-control" type="text" id="mobileNumber"
							name="mobileNumber" inputmode="tel" placeholder="9876543210"
							required>
					</div>

					<div class="form-row">
						<div class="form-group">
							<label for="department">Department</label> <input
								class="form-control" type="text" id="department"
								name="department" placeholder="e.g. Computer Science" required>
						</div>

						<div class="form-group">
							<label for="course">Course</label> <input class="form-control"
								type="text" id="course" name="course" placeholder="e.g. B.Tech"
								required>
						</div>
					</div>

					<button type="submit" class="btn btn-primary">Register</button>

					<p class="switch-link">
						Already registered? <a
							href="${pageContext.request.contextPath}/login">Login here</a> <a
							class="home" href="${pageContext.request.contextPath}/">Back
							to home</a>
					</p>

				</form>
			</div>
		</section>

	</main>

</body>
</html>
