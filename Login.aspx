<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="GrievanceTracker.Login" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - Grievance Tracker</title>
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
            max-width: 860px;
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
            width: 45%;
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
        .feature-item {
            display: flex; align-items: center; gap: 12px;
            font-size: .88rem; opacity: .9;
            margin-bottom: 14px;
        }
        .feature-item .fi-icon {
            background: rgba(255,255,255,.2);
            border-radius: 50%; width: 32px; height: 32px;
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
        }

        /* ── Right panel (form) ── */
        .auth-panel-right {
            background: #fff;
            padding: 52px 44px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .auth-panel-right h3 { font-weight: 700; font-size: 1.5rem; color: #1a1a2e; margin-bottom: 4px; }
        .auth-panel-right .subtitle { color: #6c757d; font-size: .9rem; margin-bottom: 32px; }

        /* form controls */
        .form-label { font-weight: 500; font-size: .875rem; color: #374151; margin-bottom: 6px; }
        .form-control, .form-select {
            border: 1.5px solid #e5e7eb;
            border-radius: 10px;
            padding: 10px 14px;
            font-size: .9rem;
            transition: border-color .2s, box-shadow .2s;
        }
        .form-control:focus, .form-select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,.15);
            outline: none;
        }
        .input-icon-wrap { position: relative; }
        .input-icon-wrap .bi {
            position: absolute; left: 13px; top: 50%; transform: translateY(-50%);
            color: #9ca3af; font-size: 1rem; pointer-events: none;
        }
        .input-icon-wrap .form-control,
        .input-icon-wrap .form-select { padding-left: 38px; }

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

        /* divider */
        .role-label { font-size: .75rem; font-weight: 600; text-transform: uppercase; letter-spacing: .06em; color: #9ca3af; margin-bottom: 6px; }

        /* ── Responsive ── */
        @media (max-width: 680px) {
            .auth-panel-left { display: none; }
            .auth-card { max-width: 420px; }
            .auth-panel-right { padding: 40px 28px; }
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
                    <div class="brand-icon"><i class="bi bi-exclamation-triangle-fill"></i></div>
                    <h2>Welcome Back!</h2>
                    <p>Sign in to manage and track your civic grievances efficiently.</p>

                    <div class="feature-item">
                        <div class="fi-icon"><i class="bi bi-file-earmark-text"></i></div>
                        Submit & track complaints
                    </div>
                    <div class="feature-item">
                        <div class="fi-icon"><i class="bi bi-bell"></i></div>
                        Get real-time status updates
                    </div>
                    <div class="feature-item">
                        <div class="fi-icon"><i class="bi bi-shield-check"></i></div>
                        Secure &amp; confidential
                    </div>
                </div>

                <!-- Right form panel -->
                <div class="auth-panel-right">
                    <h3>Sign In</h3>
                    <p class="subtitle">Enter your credentials to access your account</p>

                    <asp:Label ID="lblMessage" runat="server" CssClass="alert-custom d-block mb-3" Visible="false"></asp:Label>

                    <div class="mb-3">
                        <label class="form-label">Username</label>
                        <div class="input-icon-wrap">
                            <i class="bi bi-person"></i>
                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername"
                            ErrorMessage="Username is required" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <div class="input-icon-wrap">
                            <i class="bi bi-lock"></i>
                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                            ErrorMessage="Password is required" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-4">
                        <p class="role-label">Login As</p>
                        <div class="input-icon-wrap">
                            <i class="bi bi-person-badge"></i>
                            <asp:DropDownList ID="ddlUserType" runat="server" CssClass="form-select">
                                <asp:ListItem Text="User" Value="User"></asp:ListItem>
                                <asp:ListItem Text="Department" Value="Department"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn btn-auth mb-3" OnClick="btnLogin_Click" />

                    <p class="text-center text-muted mb-0" style="font-size:.875rem;">
                        Don't have an account?
                        <a class="auth-link" href="Register.aspx">Create one now</a>
                    </p>
                </div>

            </div>
        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>