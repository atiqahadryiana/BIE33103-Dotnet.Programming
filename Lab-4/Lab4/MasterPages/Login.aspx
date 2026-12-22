<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/MasterPage.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Lab4.MasterPages.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="title" runat="server">
    Login
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .login-container {
            max-width: 450px;
            margin: 0 auto;
            padding: 0;
        }

        .login-header {
            text-align: center;
            margin-bottom: 35px;
        }

        .login-header h2 {
            font-size: 32px;
            font-weight: 700;
            color: #E75480;
            margin-bottom: 10px;
        }

        .login-header p {
            font-size: 15px;
            color: #666;
            font-weight: 400;
        }

        .form-group {
            margin-bottom: 20px;
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            font-size: 14px;
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
            font-family: 'Poppins', sans-serif;
        }

        .form-group input[type="text"],
        .form-group input[type="password"] {
            padding: 13px 15px;
            border: 2px solid #FFD6E8;
            border-radius: 8px;
            font-size: 14px;
            font-family: 'Poppins', sans-serif;
            background-color: #FFF9FC;
            transition: all 0.3s ease;
        }

        .form-group input[type="text"]:focus,
        .form-group input[type="password"]:focus {
            outline: none;
            border-color: #E75480;
            background-color: #FFFFFF;
            box-shadow: 0 0 12px rgba(231, 84, 128, 0.2);
        }

        .error-message {
            font-size: 12px;
            font-weight: 500;
            color: #FF6B9D;
            margin-top: 5px;
            font-family: 'Poppins', sans-serif;
            display: block;
        }

        .status-message {
            text-align: center;
            font-size: 15px;
            font-weight: 600;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-family: 'Poppins', sans-serif;
            animation: slideIn 0.3s ease;
        }

        .status-error {
            background-color: #FFEBEE;
            color: #C62828;
            border-left: 4px solid #FF6B9D;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .button-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }

        .button-group button,
        .button-group input[type="button"],
        .button-group input[type="submit"] {
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            font-weight: 600;
            padding: 12px 35px;
            background: linear-gradient(90deg, #E75480 0%, #FF1493 100%);
            color: #FFFFFF;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(231, 84, 128, 0.3);
        }

        .button-group input[type="button"] {
            background: linear-gradient(90deg, #999 0%, #BBB 100%);
            box-shadow: 0 4px 15px rgba(150, 150, 150, 0.3);
        }

        .button-group button:hover,
        .button-group input[type="submit"]:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 25px rgba(231, 84, 128, 0.4);
        }

        .button-group input[type="button"]:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 25px rgba(150, 150, 150, 0.4);
        }

        .button-group button:active,
        .button-group input[type="submit"]:active,
        .button-group input[type="button"]:active {
            transform: translateY(-1px);
        }

        .security-note {
            text-align: center;
            font-size: 12px;
            color: #999;
            margin-top: 20px;
            font-weight: 400;
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="body" runat="server">
    <div class="login-container">
        <!-- Header Section -->
        <div class="login-header">
            <h2>Welcome Back</h2>
            <p>Sign in to your account to continue</p>
        </div>

        <!-- Status Message -->
        <asp:Label ID="lblStatus" runat="server" CssClass="status-message" Visible="false"></asp:Label>

        <!-- Login Form -->
        <div class="form-group">
            <label for="txtbox_username">Username</label>
            <asp:TextBox ID="txtbox_username" runat="server" placeholder="Enter your username"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtbox_username" ErrorMessage="Username is required" 
                CssClass="error-message"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label for="txtbox_password">Password</label>
            <asp:TextBox ID="txtbox_password" runat="server" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txtbox_password" ErrorMessage="Password is required" 
                CssClass="error-message"></asp:RequiredFieldValidator>
            <asp:RangeValidator ID="RangeValidator1" runat="server"
                ControlToValidate="txtbox_password" Type="String" MinimumValue="a" 
                MaximumValue="zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz"
                ErrorMessage="Password must be valid" CssClass="error-message"></asp:RangeValidator>
        </div>

        <!-- Buttons -->
        <div class="button-group">
            <asp:Button ID="btnSubmit" runat="server" Text="Sign In" OnClick="btnSubmit_Click" />
            <asp:Button ID="btnCancel" runat="server" Text="Clear" OnClick="btnCancel_Click" CausesValidation="false" />
        </div>

        <!-- Security Note -->
        <div class="security-note">
            ?? Demo Credentials: admin / admin
        </div>
    </div>
</asp:Content>
