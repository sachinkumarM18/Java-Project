<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Registration Successful</title>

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
	max-width: 460px;
	background: #fff;
	border: 1px solid var(--line);
	border-radius: 12px;
	box-shadow: 0 10px 30px rgba(17, 34, 78, .08);
	padding: 32px;
}

.card h2 {
	font-size: 26px;
}

.success-icon {
	width: 52px;
	height: 52px;
	border-radius: 50%;
	background: #dff6ec;
	color: var(--success);
	display: grid;
	place-items: center;
	margin-bottom: 18px;
}

/* ---------- Details list ---------- */
.details {
	margin: 24px 0;
	border-top: 1px solid var(--line);
}

.details .row {
	display: flex;
	justify-content: space-between;
	gap: 16px;
	padding: 12px 0;
	border-bottom: 1px solid var(--line);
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

/* ---------- Temporary password ---------- */
.password-box {
	background: var(--brand-tint);
	border: 1.5px dashed var(--brand);
	border-radius: 10px;
	padding: 16px;
	margin-bottom: 24px;
}

.password-box .label {
	display: block;
	font-size: 13px;
	font-weight: 600;
	color: var(--ink-soft);
	margin-bottom: 6px;
}

.password-row {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 12px;
}

.password-value {
	font: 700 20px/1.3 Consolas, 'Courier New', monospace;
	letter-spacing: .04em;
	overflow-wrap: anywhere;
}

.copy-btn {
	flex-shrink: 0;
	padding: 8px 14px;
	font: 700 13px 'Manrope', sans-serif;
	color: var(--brand);
	background: #fff;
	border: 1.5px solid var(--brand);
	border-radius: 8px;
	cursor: pointer;
}

.copy-btn:hover {
	background: var(--brand-tint);
}

.password-box .note {
	margin: 10px 0 0;
	font-size: 13px;
}

/* ---------- Buttons ---------- */
.action-stack {
	display: grid;
	gap: 14px;
}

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
				<h1>You are all set</h1>
				<p>Your student account has been created. Use the temporary
					password to sign in.</p>
			</div>

			<small>&copy; Student Management System</small>
		</section>

		<section class="landing-actions">
			<div class="card">

				<div class="success-icon" aria-hidden="true">
					<svg width="26" height="26" viewBox="0 0 24 24" fill="none"
						stroke="currentColor" stroke-width="3" stroke-linecap="round"
						stroke-linejoin="round">
						<path d="M20 6L9 17l-5-5" />
					</svg>
				</div>

				<h2>Registration successful</h2>
				<p>${registrationResponse.message}</p>

				<dl class="details">
					<div class="row">
						<dt>Student ID</dt>
						<dd>${registrationResponse.displayStudentId}</dd>
					</div>
					<div class="row">
						<dt>Name</dt>
						<dd>${registrationResponse.studentName}</dd>
					</div>
					<div class="row">
						<dt>Email</dt>
						<dd>${registrationResponse.email}</dd>
					</div>
				</dl>

				<div class="password-box">
					<span class="label">Temporary password</span>
					<div class="password-row">
						<span class="password-value" id="tempPassword">${registrationResponse.temporaryPassword}</span>
						<button type="button" class="copy-btn" id="copyBtn"
							onclick="copyPassword()">Copy</button>
					</div>
					<p class="note">Save this password now. You need it to log in.</p>
				</div>

				<div class="action-stack">
					<a class="btn btn-primary"
						href="${pageContext.request.contextPath}/login">Go to login</a> <a
						class="btn btn-outline"
						href="${pageContext.request.contextPath}/register">Create
						another student account</a>
				</div>

			</div>
		</section>

	</main>

	<script>
		function copyPassword() {
			var text = document.getElementById("tempPassword").textContent
					.trim();
			var btn = document.getElementById("copyBtn");
			function done() {
				btn.textContent = "Copied";
				setTimeout(function() {
					btn.textContent = "Copy";
				}, 1500);
			}
			if (navigator.clipboard && window.isSecureContext) {
				navigator.clipboard.writeText(text).then(done);
			} else {
				var t = document.createElement("textarea");
				t.value = text;
				document.body.appendChild(t);
				t.select();
				document.execCommand("copy");
				document.body.removeChild(t);
				done();
			}
		}
	</script>

</body>
</html>
