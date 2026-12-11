<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="student-dashboard-page.aspx.cs" Inherits="WebApplication3.WebForm4" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div style="text-align:center; padding:50px;">

        <h1 style="color:#263859;">Student Dashboard</h1>

        <h3>Welcome to Student Management System!</h3>

        <asp:Label ID="lblWelcome" runat="server"
            Font-Size="Large" ForeColor="Green"></asp:Label>

        <br /><br />

        <asp:Button ID="btnProfile" runat="server"
             Text="View My Profile"
             CssClass="btn btn-primary btn-lg"
             PostBackUrl="~/Profile.aspx?id=101"
            OnClientClick="window.location.href='profile.aspx?id=101'; return false;" />

        <asp:Button ID="btnLogout" runat="server"
            Text="Logout"
            CssClass="btn btn-danger"
            OnClick="btnLogout_Click" />

    </div>

</asp:Content>
