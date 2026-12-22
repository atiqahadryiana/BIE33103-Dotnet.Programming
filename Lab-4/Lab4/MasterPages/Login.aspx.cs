using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab4.MasterPages
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Clear any previous status messages on page load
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
                string username = txtbox_username.Text.Trim();
                string pword = txtbox_password.Text.Trim();

                // Check credentials against hardcoded values
                // In a real application, you would check against a database
                if (username.Equals("admin") && pword.Equals("admin"))
                {
                    // Successful login
                    lblStatus.Text = string.Empty;
                    Response.Redirect("~/MasterPages/Default.aspx");
                }
                else
                {
                    // Failed login
                    lblStatus.Text = "? Login unsuccessful! Please check your credentials.";
                    lblStatus.ForeColor = System.Drawing.Color.FromArgb(255, 107, 157);
                    
                    // Clear password field for security
                    txtbox_password.Text = string.Empty;
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            // Clear all form fields
            ClearLoginForm();
        }

        /// <summary>
        /// Helper method to clear all login form fields
        /// </summary>
        private void ClearLoginForm()
        {
            txtbox_username.Text = string.Empty;
            txtbox_password.Text = string.Empty;
            lblStatus.Text = string.Empty;
            
            // Set focus to username field for better UX
            txtbox_username.Focus();
        }
    }
}
