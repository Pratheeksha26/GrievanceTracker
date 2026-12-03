<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="GrievanceTracker.AdminDashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row">
        <div class="col-md-12">
            <h2>Admin Dashboard</h2>
            <hr />
        </div>
    </div>

    <div class="row">
        <div class="col-md-3 mb-3">
            <div class="card text-white bg-primary">
                <div class="card-body">
                    <h5 class="card-title">Total Users</h5>
                    <h2><asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label></h2>
                </div>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card text-white bg-success">
                <div class="card-body">
                    <h5 class="card-title">Total Complaints</h5>
                    <h2><asp:Label ID="lblTotalComplaints" runat="server" Text="0"></asp:Label></h2>
                </div>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card text-white bg-warning">
                <div class="card-body">
                    <h5 class="card-title">Pending</h5>
                    <h2><asp:Label ID="lblPending" runat="server" Text="0"></asp:Label></h2>
                </div>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card text-white bg-info">
                <div class="card-body">
                    <h5 class="card-title">Departments</h5>
                    <h2><asp:Label ID="lblDepartments" runat="server" Text="0"></asp:Label></h2>
                </div>
            </div>
        </div>
    </div>

    <ul class="nav nav-tabs" id="adminTab" role="tablist">
        <li class="nav-item" role="presentation">
            <button class="nav-link active" id="users-tab" data-bs-toggle="tab" data-bs-target="#users" type="button">Manage Users</button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" id="depts-tab" data-bs-toggle="tab" data-bs-target="#depts" type="button">Manage Departments</button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" id="complaints-tab" data-bs-toggle="tab" data-bs-target="#complaints" type="button">All Complaints</button>
        </li>
    </ul>

    <div class="tab-content mt-3">
        <!-- Users Tab -->
        <div class="tab-pane active" id="users" role="tabpanel">
            <div class="card">
                <div class="card-header">
                    <h5>Users Management</h5>
                </div>
                <div class="card-body">
                    <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" CssClass="table table-striped"
                        DataKeyNames="UserId" OnRowCommand="gvUsers_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="UserId" HeaderText="ID" />
                            <asp:BoundField DataField="Username" HeaderText="Username" />
                            <asp:BoundField DataField="FullName" HeaderText="Full Name" />
                            <asp:BoundField DataField="Email" HeaderText="Email" />
                            <asp:BoundField DataField="UserType" HeaderText="User Type" />
                            <asp:CheckBoxField DataField="IsActive" HeaderText="Active" />
                            <asp:BoundField DataField="CreatedDate" HeaderText="Registered" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnToggle" runat="server" CssClass='<%# Eval("IsActive").ToString() == "True" ? "btn btn-sm btn-warning" : "btn btn-sm btn-success" %>' 
                                        CommandName='<%# Eval("IsActive").ToString() == "True" ? "Deactivate" : "Activate" %>' 
                                        CommandArgument='<%# Eval("UserId") %>'>
                                        <%# Eval("IsActive").ToString() == "True" ? "Deactivate" : "Activate" %>
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>

        <!-- Departments Tab -->
        <div class="tab-pane" id="depts" role="tabpanel">
            <div class="card">
                <div class="card-header">
                    <h5>Add New Department</h5>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-4">
                            <asp:TextBox ID="txtDeptName" runat="server" CssClass="form-control" placeholder="Department Name"></asp:TextBox>
                        </div>
                        <div class="col-md-4">
                            <asp:TextBox ID="txtDeptType" runat="server" CssClass="form-control" placeholder="Department Type (e.g., Garbage)"></asp:TextBox>
                        </div>
                        <div class="col-md-4">
                            <asp:Button ID="btnAddDept" runat="server" Text="Add Department" CssClass="btn btn-primary" OnClick="btnAddDept_Click" />
                        </div>
                    </div>
                </div>
                <div class="card-body">
                    <asp:GridView ID="gvDepartments" runat="server" AutoGenerateColumns="False" CssClass="table table-striped"
                        DataKeyNames="DepartmentId" OnRowCommand="gvDepartments_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="DepartmentId" HeaderText="ID" />
                            <asp:BoundField DataField="DepartmentName" HeaderText="Department Name" />
                            <asp:BoundField DataField="DepartmentType" HeaderText="Type" />
                            <asp:CheckBoxField DataField="IsActive" HeaderText="Active" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnToggle" runat="server" CssClass='<%# Eval("IsActive").ToString() == "True" ? "btn btn-sm btn-warning" : "btn btn-sm btn-success" %>' 
                                        CommandName='<%# Eval("IsActive").ToString() == "True" ? "Deactivate" : "Activate" %>' 
                                        CommandArgument='<%# Eval("DepartmentId") %>'>
                                        <%# Eval("IsActive").ToString() == "True" ? "Deactivate" : "Activate" %>
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>

        <!-- Complaints Tab -->
        <div class="tab-pane" id="complaints" role="tabpanel">
            <div class="card">
                <div class="card-header">
                    <h5>All Complaints</h5>
                </div>
                <div class="card-body">
                    <asp:GridView ID="gvComplaints" runat="server" AutoGenerateColumns="False" CssClass="table table-striped"
                        AllowPaging="True" PageSize="15" OnPageIndexChanging="gvComplaints_PageIndexChanging">
                        <Columns>
                            <asp:BoundField DataField="GrievanceId" HeaderText="ID" />
                            <asp:BoundField DataField="Title" HeaderText="Title" />
                            <asp:BoundField DataField="Category" HeaderText="Category" />
                            <asp:BoundField DataField="FullName" HeaderText="Reported By" />
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                            <asp:BoundField DataField="CreatedDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnView" runat="server" CssClass="btn btn-sm btn-info" 
                                        CommandArgument='<%# Eval("GrievanceId") %>' OnClick="btnView_Click">
                                        View
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
</asp:Content>