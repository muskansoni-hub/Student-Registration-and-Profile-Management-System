
<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebApplication3._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container text-center" style="padding: 60px 15px;">

        <h1 style="color: #263859; font-weight: bold;">
            Student Management System
        </h1>

        <h3 style="color: #555; margin-top: 25px;">
            Welcome to Student Registration & Profile Management System
        </h3>

        <p style="font-size: 17px; margin-top: 20px;">
            Manage your student profile, registration and academic information easily.
        </p>

        <div style="margin-top: 35px;">

            <asp:Button
                ID="btnRegister"
                runat="server"
                Text="Register Now"
                CssClass="btn btn-primary btn-lg"
                PostBackUrl="~/student-registration-page.aspx" />

            <asp:Button
                ID="btnLogin"
                runat="server"
                Text="Login Now"
                CssClass="btn btn-success btn-lg"
                Style="margin-left: 15px;"
                PostBackUrl="~/student-login-page.aspx" />

        </div>

    </div>

</asp:Content>

