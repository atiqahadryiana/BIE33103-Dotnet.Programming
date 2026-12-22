<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/MasterPage.Master" AutoEventWireup="true" CodeBehind="ContactUs.aspx.cs" Inherits="Lab4.MasterPages.ContactUs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="title" runat="server">
    Contact Us
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .contact-container {
            max-width: 600px;
            margin: 0 auto;
            padding: 0;
        }

        .contact-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .contact-header h2 {
            font-size: 32px;
            font-weight: 700;
            color: #E75480;
            margin-bottom: 10px;
        }

        .contact-header p {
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
        .form-group input[type="email"],
        .form-group textarea {
            padding: 12px 15px;
            border: 2px solid #FFD6E8;
            border-radius: 8px;
            font-size: 14px;
            font-family: 'Poppins', sans-serif;
            background-color: #FFF9FC;
            transition: all 0.3s ease;
        }

        .form-group input[type="text"]:focus,
        .form-group input[type="email"]:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #E75480;
            background-color: #FFFFFF;
            box-shadow: 0 0 12px rgba(231, 84, 128, 0.2);
        }

        .form-group textarea {
            resize: vertical;
            font-size: 13px;
            min-height: 120px;
            font-weight: 400;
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

        .status-success {
            background-color: #E8F5E9;
            color: #2E7D32;
            border-left: 4px solid #4CAF50;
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

        .divider {
            height: 1px;
            background: linear-gradient(90deg, transparent, #FFD6E8, transparent);
            margin: 25px 0;
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="body" runat="server">
    <div class="contact-container">
        <!-- Header Section -->
        <div class="contact-header">
            <h2>Get In Touch</h2>
            <p>We'd love to hear from you. Send us your inquiry and we'll respond promptly.</p>
        </div>

        <!-- Status Message -->
        <asp:Label ID="lblStatus" runat="server" CssClass="status-message" Visible="false"></asp:Label>

        <!-- Contact Form -->
        <div class="form-group">
            <label for="txtbox_name">Full Name</label>
            <asp:TextBox ID="txtbox_name" runat="server" placeholder="Enter your full name"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txtbox_name" ErrorMessage="Full name is required" 
                CssClass="error-message"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label for="txtbox_email">Email Address</label>
            <asp:TextBox ID="txtbox_email" runat="server" placeholder="Enter your email address"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtbox_email" ErrorMessage="Email is required" 
                CssClass="error-message"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                ControlToValidate="txtbox_email" 
                ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                ErrorMessage="Please enter a valid email address" 
                CssClass="error-message"></asp:RegularExpressionValidator>
        </div>

        <div class="form-group">
            <label for="txtbox_phone">Phone Number</label>
            <asp:TextBox ID="txtbox_phone" runat="server" placeholder="Enter your phone number"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                ControlToValidate="txtbox_phone" ErrorMessage="Phone number is required" 
                CssClass="error-message"></asp:RequiredFieldValidator>
        </div>

        <div class="divider"></div>

        <div class="form-group">
            <label for="txtbox_message">Message</label>
            <asp:TextBox ID="txtbox_message" runat="server" TextMode="MultiLine" 
                placeholder="Tell us how we can help you..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txtbox_message" ErrorMessage="Message cannot be empty" 
                CssClass="error-message"></asp:RequiredFieldValidator>
        </div>

        <!-- Buttons -->
        <div class="button-group">
            <asp:Button ID="btnSubmit" runat="server" Text="Send Message" OnClick="btnSubmit_Click" />
            <asp:Button ID="btnClear" runat="server" Text="Clear Form" OnClick="btnClear_Click" CausesValidation="false" />
        </div>
    </div>
</asp:Content>
