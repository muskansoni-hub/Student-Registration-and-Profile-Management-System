<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="student-registration-page.aspx.cs" Inherits="WebApplication3.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
<h2 style="text-align:center; color:#263859;">
    Student Registration</h2>
    
<p>Full Name</p>
<asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>


    <div style="max-width:600px; margin:30px auto; padding:25px; border:1px solid #ddd; border-radius:10px;">

    <asp:RequiredFieldValidator ID="rfvName" runat="server"
        ControlToValidate="txtName"
        ErrorMessage="Name is required"
        ForeColor="Red" />

    <p>Email Address</p>
    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
        ControlToValidate="txtEmail"
        ErrorMessage="Email is required"
        ForeColor="Red" />

    <p>Password</p>
    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
        ControlToValidate="txtPassword"
        ErrorMessage="Password is required"
        ForeColor="Red" />

    <p>Confirm Password</p>
    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
    <asp:CompareValidator ID="cvPassword" runat="server"
        ControlToValidate="txtConfirmPassword"
        ControlToCompare="txtPassword"
        ErrorMessage="Passwords do not match"
        ForeColor="Red" />

    <p>Mobile Number</p>
    <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control"></asp:TextBox>
    <asp:RegularExpressionValidator ID="revMobile" runat="server"
        ControlToValidate="txtMobile"
        ValidationExpression="^[0-9]{10}$"
        ErrorMessage="Enter a valid 10-digit mobile number"
        ForeColor="Red" />

    <p>Course</p>
    <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-control">
        <asp:ListItem Text="Select Course" Value="" />
        <asp:ListItem Text="BCA" Value="BCA" />
        <asp:ListItem Text="MCA" Value="MCA" />
        <asp:ListItem Text="BBA" Value="BBA" />
        <asp:ListItem Text="Other" Value="Other" />
    </asp:DropDownList>
    <asp:RequiredFieldValidator ID="rfvCourse" runat="server"
        ControlToValidate="ddlCourse"
        InitialValue=""
        ErrorMessage="Please select a course"
        ForeColor="Red" />

    <p>Gender</p>
    <asp:RadioButtonList ID="rblGender" runat="server">
        <asp:ListItem>Male</asp:ListItem>
        <asp:ListItem>Female</asp:ListItem>
        <asp:ListItem>Other</asp:ListItem>
    </asp:RadioButtonList>

    <p>Address</p>
    <asp:TextBox ID="txtAddress" runat="server"
        TextMode="MultiLine" Rows="3" CssClass="form-control"></asp:TextBox>

    <br />

    <asp:Button ID="btnRegister" runat="server"
        Text="Register"
        CssClass="btn btn-primary"
        OnClick="btnRegister_Click" />

    <br /><br />

    <asp:ValidationSummary ID="ValidationSummary1" runat="server"
        ForeColor="Red" />

    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>

</div>

</asp:Content>
