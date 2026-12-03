<%@ Page Title="New Complaint" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="NewGrievance.aspx.cs" Inherits="GrievanceTracker.NewGrievance" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row">
        <div class="col-md-8 mx-auto">
            <div class="card">
                <div class="card-header">
                    <h4>Register New Complaint</h4>
                </div>
                <div class="card-body">
                    <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-danger w-100" Visible="false"></asp:Label>

                    <div class="mb-3">
                        <label class="form-label">Title</label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="200"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" 
                            ErrorMessage="Title is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Category</label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
                            <asp:ListItem Text="Select Category" Value=""></asp:ListItem>
                            <asp:ListItem Text="Garbage" Value="Garbage"></asp:ListItem>
                            <asp:ListItem Text="Pothole" Value="Pothole"></asp:ListItem>
                            <asp:ListItem Text="Street Light" Value="StreetLight"></asp:ListItem>
                            <asp:ListItem Text="Water Supply" Value="Water"></asp:ListItem>
                            <asp:ListItem Text="Road" Value="Road"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="ddlCategory" 
                            InitialValue="" ErrorMessage="Please select a category" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Assigned Department</label>
                        <asp:Label ID="lblDepartment" runat="server" CssClass="form-control bg-light" Text="Will be assigned automatically"></asp:Label>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Location</label>
                        <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" placeholder="Enter location"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvLocation" runat="server" ControlToValidate="txtLocation" 
                            ErrorMessage="Location is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Description</label>
                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDescription" runat="server" ControlToValidate="txtDescription" 
                            ErrorMessage="Description is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Upload Image (Optional)</label>
                        <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />
                    </div>

                    <div class="mb-3">
                        <asp:Button ID="btnSubmit" runat="server" Text="Submit Complaint" CssClass="btn btn-primary" OnClick="btnSubmit_Click" />
                        <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>