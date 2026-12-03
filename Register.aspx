<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="GrievanceTracker.Register" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register - Grievance Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        * { font-family: 'Inter', sans-serif; }
        body { margin: 0; min-height: 100vh; background-color: #f0f2f5; display: flex; flex-direction: column; }

        /* ── Top navbar ── */
        .top-nav {
            background: #0d6efd;
            padding: 12px 24px;
            display: flex;
            align-items: center;
            gap: 10px;
            color: #fff;
            font-weight: 600;
            font-size: 1.1rem;
            box-shadow: 0 2px 8px rgba(0,0,0,.15);
        }
        .top-nav i { font-size: 1.3rem; }

        /* ── Page wrapper ── */
        .page-wrapper {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 16px;
        }

        /* ── Card ── */
        .auth-card {
            display: flex;
            width: 100%;
            max-width: 880px;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(0,0,0,.15);
        }

        /* ── Left panel ── */
        .auth-panel-left {
            background: linear-gradient(145deg, #0d6efd 0%, #667eea 50%, #764ba2 100%);
            color: #fff;
            padding: 56px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: flex-start;
            width: 40%;
            flex-shrink: 0;
        }
        .auth-panel-left .brand-icon {
            background: rgba(255,255,255,.18);
            border-radius: 14px;
            width: 60px; height: 60px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.8rem;
            margin-bottom: 28px;
        }
        .auth-panel-left h2 { font-weight: 700; font-size: 1.6rem; margin-bottom: 10px; }
        .auth-panel-left p  { font-size: .95rem; opacity: .85; line-height: 1.6; margin-bottom: 32px; }
        .step-item {
            display: flex; align-items: flex-start; gap: 12px;
            font-size: .88rem; opacity: .9;
            margin-bottom: 18px;
        }
        .step-num {
            background: rgba(255,255,255,.25);
            border-radius: 50%; width: 28px; height: 28px; min-width: 28px;
            display: flex; align-items: center; justify-content: center;
            font-weight: 700; font-size: .8rem;
        }
        .step-text strong { display: block; margin-bottom: 2px; }
        .step-text span { opacity: .8; font-size: .82rem; }

        /* ── Right panel (form) ── */
        .auth-panel-right {
            background: #fff;
            padding: 48px 44px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            overflow-y: auto;
        }
        .auth-panel-right h3 { font-weight: 700; font-size: 1.5rem; color: #1a1a2e; margin-bottom: 4px; }
        .auth-panel-right .subtitle { color: #6c757d; font-size: .9rem; margin-bottom: 28px; }

        /* form controls */
        .form-label { font-weight: 500; font-size: .875rem; color: #374151; margin-bottom: 6px; }
        .form-control {
            border: 1.5px solid #e5e7eb;
            border-radius: 10px;
            padding: 10px 14px;
            font-size: .9rem;
            transition: border-color .2s, box-shadow .2s;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,.15);
            outline: none;
        }
        .input-icon-wrap { position: relative; }
        .input-icon-wrap .bi {
            position: absolute; left: 13px; top: 50%; transform: translateY(-50%);
            color: #9ca3af; font-size: 1rem; pointer-events: none;
        }
        .input-icon-wrap .form-control { padding-left: 38px; }

        /* two-column row */
        .form-row-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }

        /* button */
        .btn-auth {
            background: linear-gradient(135deg, #0d6efd, #667eea);
            border: none; color: #fff;
            padding: 12px 20px;
            border-radius: 10px;
            font-weight: 600; font-size: .95rem;
            width: 100%;
            transition: transform .2s, box-shadow .2s;
        }
        .btn-auth:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(13,110,253,.35);
            color: #fff;
        }

        /* alert */
        .alert-custom {
            border-radius: 10px; font-size: .875rem;
            border: none; background: #fee2e2; color: #b91c1c; padding: 12px 16px;
        }

        /* link */
        .auth-link { color: #0d6efd; font-weight: 500; text-decoration: none; }
        .auth-link:hover { text-decoration: underline; }

        /* password strength hint */
        .field-hint { font-size: .78rem; color: #9ca3af; margin-top: 4px; }

        /* ── Responsive ── */
        @media (max-width: 700px) {
            .auth-panel-left { display: none; }
            .auth-card { max-width: 480px; }
            .auth-panel-right { padding: 36px 24px; }
            .form-row-2 { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <!-- Top navbar matching project theme -->
    <div class="top-nav">
        <i class="bi bi-exclamation-triangle-fill"></i>
        Grievance Tracker
    </div>

    <div class="page-wrapper">
        <form id="form1" runat="server">
            <div class="auth-card">

                <!-- Left branding panel -->
                <div class="auth-panel-left">
                    <div class="brand-icon"><i class="bi bi-person-plus-fill"></i></div>
                    <h2>Join Today</h2>
                    <p>Create your account and start making your neighbourhood a better place.</p>

                    <div class="step-item">
                        <div class="step-num">1</div>
                        <div class="step-text">
                            <strong>Create your account</strong>
                            <span>Fill in your details below</span>
                        </div>
                    </div>
                    <div class="step-item">
                        <div class="step-num">2</div>
                        <div class="step-text">
                            <strong>Report an issue</strong>
                            <span>Submit your civic grievance</span>
                        </div>
                    </div>
                    <div class="step-item">
                        <div class="step-num">3</div>
                        <div class="step-text">
                            <strong>Track resolution</strong>
                            <span>Monitor progress in real-time</span>
                        </div>
                    </div>
                </div>

                <!-- Right form panel -->
                <div class="auth-panel-right">
                    <h3>Create Account</h3>
                    <p class="subtitle">Register to start reporting and tracking grievances</p>

                    <asp:Label ID="lblMessage" runat="server" CssClass="alert-custom d-block mb-3" Visible="false"></asp:Label>

                    <!-- Full Name & Username row -->
                    <div class="form-row-2 mb-3">
                        <div>
                            <label class="form-label">Full Name</label>
                            <div class="input-icon-wrap">
                                <i class="bi bi-person"></i>
                                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Your full name"></asp:TextBox>
                            </div>
                            <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName"
                                ErrorMessage="Full name is required" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        <div>
                            <label class="form-label">Username</label>
                            <div class="input-icon-wrap">
                                <i class="bi bi-at"></i>
                                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Choose a username"></asp:TextBox>
                            </div>
                            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername"
                                ErrorMessage="Username is required" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                    </div>

                    <!-- Email -->
                    <div class="mb-3">
                        <label class="form-label">Email Address</label>
                        <div class="input-icon-wrap">
                            <i class="bi bi-envelope"></i>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="you@example.com"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                            ErrorMessage="Email is required" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\\w+)*\.\w+([-.]\\w+)*"
                            ErrorMessage="Invalid email format" CssClass="text-danger small" Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>

                    <!-- Password & Confirm row -->
                    <div class="form-row-2 mb-4">
                        <div>
                            <label class="form-label">Password</label>
                            <div class="input-icon-wrap">
                                <i class="bi bi-lock"></i>
                                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Create password"></asp:TextBox>
                            </div>
                            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                                ErrorMessage="Password is required" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        <div>
                            <label class="form-label">Confirm Password</label>
                            <div class="input-icon-wrap">
                                <i class="bi bi-lock-fill"></i>
                                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Repeat password"></asp:TextBox>
                            </div>
                            <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword"
                                ControlToCompare="txtPassword" ErrorMessage="Passwords do not match"
                                CssClass="text-danger small" Display="Dynamic"></asp:CompareValidator>
                        </div>
                    </div>

                    <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn btn-auth mb-3" OnClick="btnRegister_Click" />

                    <p class="text-center text-muted mb-0" style="font-size:.875rem;">
                        Already have an account?
                        <a class="auth-link" href="Login.aspx">Sign in here</a>
                    </p>
                </div>

            </div>
        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>