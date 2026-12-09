<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Student Management System</title>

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
	font-size: clamp(36px, 5vw, 60px);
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
	max-width: 420px;
	background: #fff;
	border: 1px solid var(--line);
	border-radius: 12px;
	box-shadow: 0 10px 30px rgba(17, 34, 78, .08);
	padding: 32px;
}

.card h2 {
	font-size: 26px;
}

.action-stack {
	display: grid;
	gap: 14px;
	margin-top: 24px;
}

.action-note {
	font-size: 14px;
	margin: 22px 0 0;
	text-align: center;
}

/* ---------- Buttons ---------- */
.btn {
	display: flex;
	align-items: center;
	justify-content: center;
	width: 100%;
	padding: 14px 22px;
	font: 700 15px/1 'Manrope', sans-serif;
	border: 2px solid transparent;
	border-radius: 10px;
	text-decoration: none;
	cursor: pointer;
	transition: background .15s, border-color .15s;
}

.btn-primary {
	background: var(--brand);
	color: #fff;
}

.btn-primary:hover {
	background: var(--brand-dark);
}

.btn-outline {
	background: transparent;
	color: var(--brand);
	border-color: var(--brand);
}

.btn-outline:hover {
	background: var(--brand-tint);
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

@media ( prefers-reduced-motion : reduce) {
	* {
		transition: none !important;
	}
}
</style>
</head>

<body>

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
				<h1>Student Management System</h1>
				<p>Register once, then sign in to view and manage your student
					details in one place.</p>
			</div>

			<small>&copy; Student Management System</small>
		</section>

		<section class="landing-actions">
			<div class="card">
				<h2>Welcome</h2>
				<p>Choose how you would like to continue.</p>

				<div class="action-stack">
					<a class="btn btn-primary"
						href="${pageContext.request.contextPath}/login">Student login</a>
					<a class="btn btn-outline"
						href="${pageContext.request.contextPath}/register">Create a
						student account</a>
				</div>

				<p class="action-note">New here? Create an account first, then
					sign in.</p>
			</div>
		</section>

	</main>

</body>
</html>
