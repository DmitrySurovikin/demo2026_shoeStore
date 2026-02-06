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
    public partial class MainForm : Form
    {
        private static string connectionString = "Host=localhost;Database=bashmaki;Username=postgres;Password=1234";

        public MainForm()
        {
            InitializeComponent();
        }

        public void UpdateProducts()
        {
            flowLayoutPanel1.Controls.Clear();

            using (var conn = new NpgsqlConnection(connectionString))
            {
                conn.Open();

                var sql = @"SELECT 
                        t.article, 
                        t.descryption, 
                        t.cost, t.discount, t.count, t.photo,
                        tc.name AS category_name,
                        tt.name AS type_name,
                        p.name AS manufacturer_name,
                        s.name AS supplier_name
                    FROM products AS t
                    JOIN categories AS tc ON t.tovar_cathegory_id = tc.id
                    JOIN shoe_types AS tt ON t.tovar_type_id = tt.id
                    JOIN manufacturers AS p ON t.proizvoditel_id = p.id
                    JOIN suppliers AS s ON t.postavshik_id = s.id
                    WHERE 1=1";

                if (!string.IsNullOrWhiteSpace(searchBox.Text))
                {
                    string searchText = searchBox.Text;
                    sql += $" AND (t.descryption ILIKE '%{searchText}%')";
                }

                if (disableCheckBox.Checked)
                {
                    sql += " AND t.count > 0";
                }

                if (radioBtnASC.Checked)
                {
                    sql += " ORDER BY t.cost ASC";
                }
                else if (radioBtnDESC.Checked)
                {
                    sql += " ORDER BY t.cost DESC";
                }

                using (var cmd = new NpgsqlCommand(sql, conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        ProductControl item = new ProductControl();
                        item.SetData(
                            reader["article"].ToString(),            
                            reader["descryption"].ToString(),       
                            reader["category_name"].ToString(),    
                            reader["type_name"].ToString(),        
                            reader["manufacturer_name"].ToString(),  
                            reader["supplier_name"].ToString(),      
                            Convert.ToDecimal(reader["cost"]),     
                            Convert.ToInt32(reader["discount"]),   
                            Convert.ToInt32(reader["count"]),      
                            reader["photo"].ToString()            
                        );

                        item.Margin = new Padding(10);
                        item.Width = flowLayoutPanel1.Width - 60; 

                        flowLayoutPanel1.Controls.Add(item);
                    }
                }
            }
        }


        private void MainForm_Load(object sender, EventArgs e)
        {
            userLbl.Text = Program.CurrentFio;

            if (Program.CurrentRole == 1 || Program.CurrentRole == 2)
            {
                ordersBtn.Visible = true;
            }
            else
            {
                ordersBtn.Visible = false;
            }

            if (Program.CurrentRole == 1)
            {
                createTovarBtn.Visible = true;
            }
            else
            {
                createTovarBtn.Visible = false;
            }

            UpdateProducts();
        }

        private void searchBox_TextChanged(object sender, EventArgs e)
        {
            UpdateProducts();
        }

        private void inStockCheckBox_CheckedChanged(object sender, EventArgs e)
        {
            UpdateProducts();
        }

        private void priceAscRadioButton_CheckedChanged(object sender, EventArgs e)
        {
            UpdateProducts();
        }

        private void priceDescRadioButton_CheckedChanged(object sender, EventArgs e)
        {
            UpdateProducts();
        }

        private void ordersBtn_Click(object sender, EventArgs e)
        {
            OrdersForm orders = new OrdersForm();
            orders.Show();
            this.Hide(); 
        }

        private void backButton_Click(object sender, EventArgs e)
        {
            LoginForm loginForm = new LoginForm();
            loginForm.Show();
            this.Close();
        }

        private void addButton_Click(object sender, EventArgs e)
        {
            AddEditForm form = new AddEditForm(null);
            form.ShowDialog(); 
            UpdateProducts();
        }
    }
}

