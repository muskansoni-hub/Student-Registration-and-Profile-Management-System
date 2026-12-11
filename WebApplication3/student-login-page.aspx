<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="student-login-page.aspx.cs" Inherits="WebApplication3.WebForm3" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
<h2 style="text-align:center; color:#263859;">
    Student Login
</h2>

<div style="max-width:450px; margin:30px auto; padding:25px; border:1px solid #ddd; border-radius:10px;">

    <p>Email Address</p>
    <asp:TextBox ID="txtLoginEmail" runat="server"
    TextMode="Email" CssClass="form-control"></asp:TextBox>

    <asp:RequiredFieldValidator ID="rfvLoginEmail" runat="server"
        ControlToValidate="txtLoginEmail"
        ErrorMessage="Email is required"
        ForeColor="Red" />

    <p>Password</p>
    <asp:TextBox ID="txtLoginPassword" runat="server"
        TextMode="Password" CssClass="form-control"></asp:TextBox>

    <asp:RequiredFieldValidator ID="rfvLoginPassword" runat="server"
        ControlToValidate="txtLoginPassword"
        ErrorMessage="Password is required"
        ForeColor="Red" />

    <br />
    <br />

<asp:CheckBox ID="chkRememberEmail" runat="server"
    Text="Remember my Email" />

<br /><br />
    <asp:Button ID="btnLogin" runat="server"
        Text="Login"
        CssClass="btn btn-success"
        OnClick="btnLogin_Click" />

    <br /><br />

    <asp:Label ID="lblLoginMessage" runat="server"
        ForeColor="Red"></asp:Label>

</div>

</asp:Content>
