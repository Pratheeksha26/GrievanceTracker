<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="GrievanceTracker.Default" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Grievance Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .hero { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 100px 0; }
        .feature-card { border: none; border-radius: 10px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); transition: transform 0.3s; }
        .feature-card:hover { transform: translateY(-5px); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <a class="navbar-brand" href="#">Grievance Tracker</a>
                <div class="navbar-nav ms-auto">
                    <a class="nav-link" href="Login.aspx">Login</a>
                    <a class="nav-link" href="Register.aspx">Register</a>
                </div>
            </div>
        </nav>

        <div class="hero text-center">
            <div class="container">
                <h1 class="display-4">Report Issues, Track Solutions</h1>
                <p class="lead">Your one-stop platform for reporting civic issues and tracking their resolution</p>
                <a href="Register.aspx" class="btn btn-light btn-lg">Get Started</a>
            </div>
        </div>

        <div class="container py-5">
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="card feature-card p-4">
                        <div class="text-center mb-3">
                            <i class="bi bi-exclamation-triangle" style="font-size: 3rem; color: #667eea;"></i>
                        </div>
                        <h5 class="text-center">Report Issues</h5>
                        <p class="text-center text-muted">Easily report problems like potholes, garbage, or street light issues</p>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="card feature-card p-4">
                        <div class="text-center mb-3">
                            <i class="bi bi-camera" style="font-size: 3rem; color: #667eea;"></i>
                        </div>
                        <h5 class="text-center">Upload Images</h5>
                        <p class="text-center text-muted">Add photos to help authorities better understand the issue</p>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="card feature-card p-4">
                        <div class="text-center mb-3">
                            <i class="bi bi-graph-up" style="font-size: 3rem; color: #667eea;"></i>
                        </div>
                        <h5 class="text-center">Track Progress</h5>
                        <p class="text-center text-muted">Monitor the status of your complaints in real-time</p>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>