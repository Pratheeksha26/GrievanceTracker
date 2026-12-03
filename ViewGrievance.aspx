<%@ Page Title="View Complaint" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewGrievance.aspx.cs" Inherits="GrievanceTracker.ViewGrievance" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row">
        <div class="col-md-8 mx-auto">
            <div class="card">
                <div class="card-header">
                    <h4>Complaint Details</h4>
                </div>
                <div class="card-body">
                    <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-info w-100" Visible="false"></asp:Label>

                    <div class="row mb-3">
                        <div class="col-md-4 fw-bold">Complaint ID:</div>
                        <div class="col-md-8"><asp:Label ID="lblGrievanceId" runat="server"></asp:Label></div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-4 fw-bold">Title:</div>
                        <div class="col-md-8"><asp:Label ID="lblTitle" runat="server"></asp:Label></div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-4 fw-bold">Category:</div>
                        <div class="col-md-8"><asp:Label ID="lblCategory" runat="server"></asp:Label></div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-4 fw-bold">Department:</div>
                        <div class="col-md-8"><asp:Label ID="lblDepartment" runat="server"></asp:Label></div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-4 fw-bold">Location:</div>
                        <div class="col-md-8"><asp:Label ID="lblLocation" runat="server"></asp:Label></div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-4 fw-bold">Reported By:</div>
                        <div class="col-md-8"><asp:Label ID="lblReportedBy" runat="server"></asp:Label></div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-4 fw-bold">Reported Date:</div>
                        <div class="col-md-8"><asp:Label ID="lblDate" runat="server"></asp:Label></div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-4 fw-bold">Status:</div>
                        <div class="col-md-8">
                            <asp:Label ID="lblStatus" runat="server" CssClass="badge bg-warning"></asp:Label>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-4 fw-bold">Description:</div>
                        <div class="col-md-8">
                            <asp:Label ID="lblDescription" runat="server"></asp:Label>
                        </div>
                    </div>

                    <div class="row mb-3" id="divImage" runat="server" visible="false">
                        <div class="col-md-4 fw-bold">Image:</div>
                        <div class="col-md-8">
                            <asp:Image ID="imgGrievance" runat="server" CssClass="img-fluid" Width="300" />
                        </div>
                    </div>

                    <hr />

                    <h5>Status Updates</h5>
                    <asp:GridView ID="gvUpdates" runat="server" AutoGenerateColumns="False" CssClass="table table-sm table-bordered">
                        <Columns>
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                            <asp:BoundField DataField="Comments" HeaderText="Comments" />
                            <asp:BoundField DataField="FullName" HeaderText="Updated By" />
                            <asp:BoundField DataField="UpdatedDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy HH:mm}" />
                        </Columns>
                    </asp:GridView>

                    <div class="row mt-3">
                        <div class="col-md-12">
                            <asp:Button ID="btnBack" runat="server" Text="Back" CssClass="btn btn-secondary" OnClick="btnBack_Click" CausesValidation="false" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>