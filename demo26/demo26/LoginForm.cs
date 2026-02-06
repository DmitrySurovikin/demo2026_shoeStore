using Npgsql;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace demo26
{
    public partial class LoginForm : Form
    {
        private static string connectionString = "Host=localhost;Database=bashmaki;Username=postgres;Password=1234";

        public LoginForm()
        {
            InitializeComponent();
        }

        private void btnLogin_Click(object sender, EventArgs e)
        {
            string login = txtLogin.Text; 
            string password = txtPassword.Text;

            if (string.IsNullOrEmpty(login) || string.IsNullOrEmpty(password))
            {
                MessageBox.Show("Введите логин или пароль");
                return;
            }

            using (var conn = new NpgsqlConnection(connectionString))
            {
                conn.Open();
                var sql = @"SELECT * FROM accounts WHERE login = @login AND password = @password";

                using (NpgsqlCommand cmd = new NpgsqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("login", login);
                    cmd.Parameters.AddWithValue("password", password);

                    using (var reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            Program.CurrentRole = Convert.ToInt32(reader["role_id"]);
                            Program.CurrentFio = reader["full_name"].ToString();

                            MessageBox.Show("Добро пожаловать, " + Program.CurrentFio + "!");
                            MainForm productForm = new MainForm();
                            productForm.Show();
                            this.Hide();
                        }
                        else
                        {
                            MessageBox.Show("Неверный логин или пароль");
                        }
                    }
                }
            }
        }

        private void btnGuest_Click(object sender, EventArgs e)
        {
            Program.CurrentRole = 0;
            Program.CurrentFio = "Гость";

            MainForm productForm = new MainForm();
            productForm.Show();
            this.Hide();
        }
    }
}
