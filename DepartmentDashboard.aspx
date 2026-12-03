<%@ Page Title="Department Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DepartmentDashboard.aspx.cs" Inherits="GrievanceTracker.DepartmentDashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row">
        <div class="col-md-12">
            <h2>Department Dashboard</h2>
            <hr />
        </div>
    </div>

    <!-- Statistics Cards - All 4 displayed properly -->
    <div class="row">
        <div class="col-md-3 mb-3">
            <div class="card text-white bg-primary">
                <div class="card-body">
                    <h5 class="card-title">Total Complaints</h5>
                    <h2><asp:Label ID="lblTotal" runat="server" Text="0"></asp:Label></h2>
                </div>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card text-white bg-info">
                <div class="card-body">
                    <h5 class="card-title">In Progress</h5>
                    <h2><asp:Label ID="lblInProgress" runat="server" Text="0"></asp:Label></h2>
                </div>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card text-white bg-success">
                <div class="card-body">
                    <h5 class="card-title">Completed</h5>
                    <h2><asp:Label ID="lblCompleted" runat="server" Text="0"></asp:Label></h2>
                </div>
            </div>
        </div>
    </div>

    <!-- Tabs -->
    <div class="row">
        <div class="col-md-12">
            <ul class="nav nav-tabs" id="myTab" role="tablist">

                <li class="nav-item" role="presentation">
                    <button class="nav-link active" id="pending-tab" data-bs-toggle="tab" data-bs-target="#pending" type="button">Pending</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="inprogress-tab" data-bs-toggle="tab" data-bs-target="#inprogress" type="button">In Progress</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="completed-tab" data-bs-toggle="tab" data-bs-target="#completed" type="button">Completed</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="rejected-tab" data-bs-toggle="tab" data-bs-target="#rejected" type="button">Rejected</button>
                </li>
            </ul>
            
            <div class="tab-content mt-3">
                <!-- Pending Tab -->
                <div class="tab-pane active" id="pending" role="tabpanel">
                    <asp:GridView ID="gvPending" runat="server" AutoGenerateColumns="False" CssClass="table table-striped"
                        OnRowCommand="gvPending_RowCommand" DataKeyNames="GrievanceId">
                        <Columns>
                            <asp:BoundField DataField="GrievanceId" HeaderText="ID" />
                            <asp:BoundField DataField="Title" HeaderText="Title" />
                            <asp:BoundField DataField="FullName" HeaderText="Reported By" />
                            <asp:BoundField DataField="Location" HeaderText="Location" />
                            <asp:BoundField DataField="CreatedDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnView" runat="server" CssClass="btn btn-sm btn-info" 
                                        CommandName="View" CommandArgument='<%# Eval("GrievanceId") %>'>
                                        <i class="bi bi-eye"></i> View
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnAccept" runat="server" CssClass="btn btn-sm btn-success" 
                                        CommandName="Accept" CommandArgument='<%# Eval("GrievanceId") %>'>
                                        <i class="bi bi-check-circle"></i> Accept
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnReject" runat="server" CssClass="btn btn-sm btn-danger" 
                                        CommandName="Reject" CommandArgument='<%# Eval("GrievanceId") %>'>
                                        <i class="bi bi-x-circle"></i> Reject
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <!-- In Progress Tab -->
                <div class="tab-pane" id="inprogress" role="tabpanel">
                    <asp:GridView ID="gvInProgress" runat="server" AutoGenerateColumns="False" CssClass="table table-striped"
                        OnRowCommand="gvInProgress_RowCommand" DataKeyNames="GrievanceId">
                        <Columns>
                            <asp:BoundField DataField="GrievanceId" HeaderText="ID" />
                            <asp:BoundField DataField="Title" HeaderText="Title" />
                            <asp:BoundField DataField="FullName" HeaderText="Reported By" />
                            <asp:BoundField DataField="Location" HeaderText="Location" />
                            <asp:BoundField DataField="CreatedDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnView" runat="server" CssClass="btn btn-sm btn-info" 
                                        CommandName="View" CommandArgument='<%# Eval("GrievanceId") %>'>
                                        <i class="bi bi-eye"></i> View
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnComplete" runat="server" CssClass="btn btn-sm btn-primary" 
                                        CommandName="Complete" CommandArgument='<%# Eval("GrievanceId") %>'>
                                        <i class="bi bi-check2-all"></i> Complete
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
                
                <!-- Completed Tab -->
                <div class="tab-pane" id="completed" role="tabpanel">
                    <asp:GridView ID="gvCompleted" runat="server" AutoGenerateColumns="False" CssClass="table table-striped"
                        OnRowCommand="gvCompleted_RowCommand" DataKeyNames="GrievanceId">
                        <Columns>
                            <asp:BoundField DataField="GrievanceId" HeaderText="ID" />
                            <asp:BoundField DataField="Title" HeaderText="Title" />
                            <asp:BoundField DataField="FullName" HeaderText="Reported By" />
                            <asp:BoundField DataField="Location" HeaderText="Location" />
                            <asp:BoundField DataField="CreatedDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:BoundField DataField="UpdatedDate" HeaderText="Completed Date" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnView" runat="server" CssClass="btn btn-sm btn-info" 
                                        CommandName="View" CommandArgument='<%# Eval("GrievanceId") %>'>
                                        <i class="bi bi-eye"></i> View
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <!-- Rejected Tab -->
                <div class="tab-pane" id="rejected" role="tabpanel">
                    <asp:GridView ID="gvRejected" runat="server" AutoGenerateColumns="False" CssClass="table table-striped"
                        OnRowCommand="gvRejected_RowCommand" DataKeyNames="GrievanceId">
                        <Columns>
                            <asp:BoundField DataField="GrievanceId" HeaderText="ID" />
                            <asp:BoundField DataField="Title" HeaderText="Title" />
                            <asp:BoundField DataField="FullName" HeaderText="Reported By" />
                            <asp:BoundField DataField="Location" HeaderText="Location" />
                            <asp:BoundField DataField="CreatedDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:BoundField DataField="UpdatedDate" HeaderText="Rejected Date" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnView" runat="server" CssClass="btn btn-sm btn-info"
                                        CommandName="View" CommandArgument='<%# Eval("GrievanceId") %>'>
                                        <i class="bi bi-eye"></i> View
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