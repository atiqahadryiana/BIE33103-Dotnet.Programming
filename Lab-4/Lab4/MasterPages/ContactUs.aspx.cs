using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab4.MasterPages
{
    public partial class ContactUs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Clear any previous status messages on initial page load
            if (!IsPostBack)
            {
                lblStatus.Text = string.Empty;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Validate all validators pass before processing
            if (Page.IsValid)
            {
                // Get and trim form input
                string name = txtbox_name.Text.Trim();
                string email = txtbox_email.Text.Trim();
                string phone = txtbox_phone.Text.Trim();
                string message = txtbox_message.Text.Trim();

                // Additional validation
                if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || 
                    string.IsNullOrEmpty(phone) || string.IsNullOrEmpty(message))
                {
                    lblStatus.Text = "? All fields are required. Please fill in all fields.";
                    lblStatus.ForeColor = System.Drawing.Color.FromArgb(255, 107, 157);
                    return;
                }

                // Process the contact form
                // In a real application, you would:
                // 1. Save to database
                // 2. Send email notification
                // 3. Log the contact request
                // For now, we'll just display a success message

                ProcessContactForm(name, email, phone, message);

                // Clear the form after successful submission
                ClearContactForm();

                // Display success message
                DisplaySuccessMessage(name);
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            // Clear all form fields and messages
            ClearContactForm();
            lblStatus.Text = string.Empty;
            
            // Set focus to first field for better UX
            txtbox_name.Focus();
        }

        /// <summary>
        /// Helper method to clear all contact form fields
        /// </summary>
        private void ClearContactForm()
        {
            txtbox_name.Text = string.Empty;
            txtbox_email.Text = string.Empty;
            txtbox_phone.Text = string.Empty;
            txtbox_message.Text = string.Empty;
        }

        /// <summary>
        /// Process the contact form submission
        /// This method can be extended to save to database, send emails, etc.
        /// </summary>
        /// <param name="name">Customer name</param>
        /// <param name="email">Customer email</param>
        /// <param name="phone">Customer phone</param>
        /// <param name="message">Customer message</param>
        private void ProcessContactForm(string name, string email, string phone, string message)
        {
            try
            {
                // TODO: Implement actual processing logic here
                // Examples:
                // - Save to database
                // - Send email to support team
                // - Create support ticket
                // - Log to file
                
                // For now, just log to console in debug mode
                System.Diagnostics.Debug.WriteLine($"Contact Form Submitted - Name: {name}, Email: {email}, Phone: {phone}");
            }
            catch (Exception ex)
            {
                // Log any errors
                System.Diagnostics.Debug.WriteLine($"Error processing contact form: {ex.Message}");
                lblStatus.Text = "? An error occurred while processing your request. Please try again later.";
                lblStatus.ForeColor = System.Drawing.Color.FromArgb(255, 107, 157);
            }
        }

        /// <summary>
        /// Display success message to the user
        /// </summary>
        /// <param name="name">Customer name for personalized message</param>
        private void DisplaySuccessMessage(string name)
        {
            lblStatus.Text = $"? Thank you, {name}! We have received your message and will get back to you soon.";
            lblStatus.ForeColor = System.Drawing.Color.FromArgb(76, 175, 80);
        }
    }
}
