<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Student Dashboard</title>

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
	--brand-tint: #e8eeff;
	--accent: #12b39a;
	--paper: #f4f6fb;
	--line: #dfe5f2;
	--success: #12915f;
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

/* ---------- Top bar ---------- */
.topbar {
	background: #fff;
	border-bottom: 1px solid var(--line);
}

.topbar-inner {
	max-width: 1080px;
	margin: 0 auto;
	padding: 14px 24px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 16px;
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

.user-chip {
	display: flex;
	align-items: center;
	gap: 10px;
	padding: 6px 14px 6px 6px;
	background: var(--paper);
	border: 1px solid var(--line);
	border-radius: 999px;
	font-size: 14px;
	font-weight: 600;
	min-width: 0;
}

.avatar {
	width: 32px;
	height: 32px;
	border-radius: 50%;
	background: var(--brand);
	color: #fff;
	display: grid;
	place-items: center;
	font-weight: 800;
	text-transform: uppercase;
	flex-shrink: 0;
}

.user-email {
	overflow: hidden;
	text-overflow: ellipsis;
	white-space: nowrap;
}

/* ---------- Hero band ---------- */
.hero {
	background: var(--ink);
	color: #fff;
	position: relative;
	overflow: hidden;
}

.hero::before {
	content: "";
	position: absolute;
	inset: 0;
	background: repeating-linear-gradient(to bottom, transparent 0 47px, rgba(255, 255,
		255, .06) 47px 48px);
	pointer-events: none;
}

.hero-inner {
	position: relative;
	max-width: 1080px;
	margin: 0 auto;
	padding: 64px 24px 96px;
}

.hero h1 {
	font-size: clamp(32px, 4.6vw, 52px);
	font-weight: 800;
	margin-bottom: 12px;
}

.hero p {
	color: #b9c5e6;
	font-size: 18px;
	margin: 0;
}

/* ---------- Content ---------- */
.content {
	max-width: 1080px;
	margin: -48px auto 48px;
	padding: 0 24px;
	position: relative;
}

.card {
	max-width: 520px;
	background: #fff;
	border: 1px solid var(--line);
	border-radius: 12px;
	box-shadow: 0 10px 30px rgba(17, 34, 78, .08);
	padding: 28px 32px;
}

.status {
	display: flex;
	align-items: center;
	gap: 12px;
	margin-bottom: 20px;
	font-weight: 700;
	color: var(--success);
}

.status-icon {
	width: 36px;
	height: 36px;
	border-radius: 50%;
	background: #dff6ec;
	display: grid;
	place-items: center;
	flex-shrink: 0;
}

.details {
	margin: 0;
	border-top: 1px solid var(--line);
}

.details .row {
	display: flex;
	justify-content: space-between;
	gap: 16px;
	padding: 14px 0 0;
}

.details dt {
	color: var(--ink-soft);
	font-size: 14px;
	font-weight: 600;
	flex-shrink: 0;
}

.details dd {
	margin: 0;
	font-weight: 700;
	text-align: right;
	overflow-wrap: anywhere;
}

.btn {
	display: flex;
	align-items: center;
	justify-content: center;
	width: 100%;
	margin-top: 24px;
	padding: 14px 22px;
	font: 700 15px/1 'Manrope', sans-serif;
	border: 2px solid var(--brand);
	border-radius: 10px;
	color: var(--brand);
	text-decoration: none;
	transition: background .15s;
}

.btn:hover {
	background: var(--brand-tint);
}

@media ( max-width : 600px) {
	.hero-inner {
		padding: 40px 24px 80px;
	}
	.brand span.brand-text {
		display: none;
	}
	.card {
		padding: 24px;
	}
}
</style>
</head>

<body>

	<header class="topbar">
		<div class="topbar-inner">
			<div class="brand">
				<span class="brand-mark" aria-hidden="true"> <svg width="22"
						height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor"
						stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
						<path d="M22 10L12 5 2 10l10 5 10-5z" />
						<path d="M6 12v5c3 2 9 2 12 0v-5" />
					</svg>
				</span> <span class="brand-text">Student Portal</span>
			</div>

			<div class="user-chip">
				<span class="avatar" id="avatar" aria-hidden="true">S</span> <span
					class="user-email" id="chipEmail">${sessionScope.loggedInStudentEmail}</span>
			</div>
		</div>
	</header>

	<section class="hero">
		<div class="hero-inner">
			<h1>Welcome to your dashboard</h1>
			<p>You are signed in and ready to go.</p>
		</div>
	</section>

	<main class="content">
		<div class="card">
			<div class="status">
				<span class="status-icon" aria-hidden="true"> <svg width="18"
						height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor"
						stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
						<path d="M20 6L9 17l-5-5" />
					</svg>
				</span> You have successfully logged in.
			</div>

			<dl class="details">
				<div class="row">
					<dt>Logged-in email</dt>
					<dd>${sessionScope.loggedInStudentEmail}</dd>
				</div>
			</dl>

			<a class="btn" href="${pageContext.request.contextPath}/">Back to
				home</a>
		</div>
	</main>

	<script>
		// Show the first letter of the email in the avatar circle
		(function() {
			var email = document.getElementById("chipEmail").textContent.trim();
			if (email) {
				document.getElementById("avatar").textContent = email.charAt(0);
			}
		})();
	</script>

</body>
</html>
