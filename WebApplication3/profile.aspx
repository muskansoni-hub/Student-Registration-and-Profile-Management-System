<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="profile.aspx.cs" Inherits="WebApplication3.Profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="text-align:center; padding:40px;">

        <h1 style="color:#263859;">Student Profile</h1>

        <hr />

        <h3>Student Details</h3>

        <asp:Label ID="lblStudentID" runat="server"
            Font-Size="Large"></asp:Label>

        <br /><br />

        <asp:Label ID="lblName" runat="server"
            Font-Size="Large"></asp:Label>

        <br /><br />

        <asp:Label ID="lblEmail" runat="server"
            Font-Size="Large"></asp:Label>

        <br /><br />

        <asp:Label ID="lblCourse" runat="server"
            Font-Size="Large"></asp:Label>

        <br /><br />

        <asp:Button ID="btnBack" runat="server"
            Text="Back to Dashboard"
            PostBackUrl="~/student-dashboard-page.aspx"
            CssClass="btn btn-primary" />

    </div>

</asp:Content>
