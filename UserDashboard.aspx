<%@ Page Title="User Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserDashboard.aspx.cs" Inherits="GrievanceTracker.UserDashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Page Header -->
    <div class="row mb-2">
        <div class="col-md-8">
            <h2>User Dashboard</h2>
        </div>
        <div class="col-md-4 text-end">
            <asp:Button ID="btnNewGrievance" runat="server" Text="+ New Complaint" CssClass="btn btn-primary" OnClick="btnNewGrievance_Click" />
        </div>
    </div>
    <hr />

    <!-- Stats Cards -->
    <div class="row mb-4">
        <div class="col-md-4 mb-3">
            <div class="card text-white bg-primary">
                <div class="card-body">
                    <h5 class="card-title">My Complaints</h5>
                    <h2><asp:Label ID="lblMyComplaints" runat="server" Text="0"></asp:Label></h2>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="card text-white bg-success">
                <div class="card-body">
                    <h5 class="card-title">Resolved</h5>
                    <h2><asp:Label ID="lblResolved" runat="server" Text="0"></asp:Label></h2>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-3">
            <div class="card text-white bg-warning">
                <div class="card-body">
                    <h5 class="card-title">Pending / In Progress</h5>
                    <h2><asp:Label ID="lblPending" runat="server" Text="0"></asp:Label></h2>
                </div>
            </div>
        </div>
    </div>

    <!-- ═══ MY COMPLAINTS STATUS TRACKER ═══ -->
    <div class="card mb-4 border-0 shadow-sm">
        <div class="card-header bg-dark text-white d-flex align-items-center gap-2">
            <i class="bi bi-clock-history"></i>
            <strong>My Complaint Status Tracker</strong>
        </div>
        <div class="card-body p-0">
            <asp:Repeater ID="rptMyComplaints" runat="server">
                <HeaderTemplate>
                    <div class="list-group list-group-flush">
                </HeaderTemplate>
                <ItemTemplate>
                    <div class="list-group-item d-flex align-items-center justify-content-between py-3 px-4">
                        <div>
                            <div class="fw-semibold"><%# Eval("Title") %></div>
                            <div class="text-muted small">
                                <i class="bi bi-tag"></i> <%# Eval("Category") %> &nbsp;·&nbsp;
                                <i class="bi bi-geo-alt"></i> <%# Eval("Location") %> &nbsp;·&nbsp;
                                <i class="bi bi-calendar3"></i> <%# Eval("CreatedDate", "{0:dd-MMM-yyyy}") %>
                            </div>
                        </div>
                        <div class="d-flex align-items-center gap-3">
                            <asp:Label ID="lblStatus" runat="server"
                                Text='<%# Eval("Status") %>'
                                CssClass='<%# GetStatusBadge(Eval("Status").ToString()) %>'>
                            </asp:Label>
                            <a href='<%# "ViewGrievance.aspx?id=" + Eval("GrievanceId") %>' class="btn btn-sm btn-outline-primary">
                                <i class="bi bi-eye"></i> View
                            </a>
                        </div>
                    </div>
                </ItemTemplate>
                <FooterTemplate>
                    </div>
                </FooterTemplate>
            </asp:Repeater>
            <asp:Panel ID="pnlNoComplaints" runat="server" Visible="false" CssClass="text-center text-muted py-4">
                <i class="bi bi-inbox" style="font-size:2rem;"></i>
                <p class="mt-2 mb-0">You haven't submitted any complaints yet.</p>
                <asp:LinkButton ID="lnkNewComplaint" runat="server" CssClass="btn btn-primary btn-sm mt-2" OnClick="btnNewGrievance_Click">+ Submit Complaint</asp:LinkButton>
            </asp:Panel>
        </div>
    </div>

    <!-- ═══ ALL COMPLAINTS WITH FILTERS ═══ -->
    <div class="card border-0 shadow-sm mb-5">
        <div class="card-header bg-white d-flex align-items-center justify-content-between flex-wrap gap-2">
            <strong><i class="bi bi-funnel"></i> All My Complaints</strong>
            <div class="d-flex gap-2 flex-wrap align-items-center">
                <!-- Search -->
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control form-control-sm" placeholder="Search by title..." style="width:180px;"></asp:TextBox>
                <!-- Category filter — values match actual DB categories -->
                <asp:DropDownList ID="ddlCategoryFilter" runat="server" CssClass="form-select form-select-sm" style="width:150px;">
                    <asp:ListItem Text="All Categories" Value=""></asp:ListItem>
                    <asp:ListItem Text="Garbage" Value="Garbage"></asp:ListItem>
                    <asp:ListItem Text="Pothole" Value="Pothole"></asp:ListItem>
                    <asp:ListItem Text="Street Light" Value="Street Light"></asp:ListItem>
                    <asp:ListItem Text="Water Supply" Value="Water Supply"></asp:ListItem>
                    <asp:ListItem Text="Road" Value="Road"></asp:ListItem>
                    <asp:ListItem Text="Other" Value="Other"></asp:ListItem>
                </asp:DropDownList>
                <!-- Status filter -->
                <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="form-select form-select-sm" style="width:140px;">
                    <asp:ListItem Text="All Statuses" Value=""></asp:ListItem>
                    <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                    <asp:ListItem Text="In Progress" Value="InProgress"></asp:ListItem>
                    <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>
                    <asp:ListItem Text="Rejected" Value="Rejected"></asp:ListItem>
                </asp:DropDownList>
                <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-sm btn-primary" OnClick="btnFilter_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnClear_Click" />
            </div>
        </div>
        <div class="card-body p-0">
            <asp:Label ID="lblFilterInfo" runat="server" CssClass="d-block text-muted small px-3 pt-2" Visible="false"></asp:Label>
            <asp:GridView ID="gvGrievances" runat="server" AutoGenerateColumns="False" CssClass="table table-hover mb-0"
                AllowPaging="True" PageSize="10" OnPageIndexChanging="gvGrievances_PageIndexChanging">
                <Columns>
                    <asp:BoundField DataField="GrievanceId" HeaderText="ID" />
                    <asp:BoundField DataField="Title" HeaderText="Title" />
                    <asp:BoundField DataField="Category" HeaderText="Category" />
                    <asp:BoundField DataField="Location" HeaderText="Location" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# GetStatusBadge(Eval("Status").ToString()) %>'><%# Eval("Status") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="CreatedDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnView" runat="server" CssClass="btn btn-sm btn-info"
                                CommandArgument='<%# Eval("GrievanceId") %>' OnClick="btnView_Click">
                                <i class="bi bi-eye"></i> View
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>