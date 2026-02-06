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
    public partial class OrdersForm : Form
    {
        private static string connectionString = "Host=localhost;Database=bashmaki;Username=postgres;Password=1234";

        public OrdersForm()
        {
            InitializeComponent();
        }

        private void OrdersForm_Load(object sender, EventArgs e)
        {
            LoadStatuses();
            LoadOrders();
        }

        private void LoadStatuses()
        {
            filterComboBox.Items.Clear();
            filterComboBox.Items.Add("Все статусы");

            using (var conn = new NpgsqlConnection(connectionString))
            {
                conn.Open();
                var sql = "SELECT id, name FROM statuses";
                using (var cmd = new NpgsqlCommand(sql, conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        filterComboBox.Items.Add(new ComboBoxItem
                        {
                            Value = Convert.ToInt32(reader["id"]),
                            Text = reader["name"].ToString()
                        });
                    }
                }
            }
            filterComboBox.SelectedIndex = 0;
        }

        public void LoadOrders()
        {
            ordersFlowPanel.Controls.Clear();

            using (var conn = new NpgsqlConnection(connectionString))
            {
                conn.Open();

                var sql = @"SELECT 
                                o.id, 
                                o.date_of_order, 
                                os.name AS status_name, 
                                p.name AS point_name
                            FROM customer_orders AS o
                            JOIN statuses AS os ON o.order_status_id = os.id
                            JOIN pickup_points AS p ON o.point_of_delivery_id = p.id
                            WHERE 1=1";

                if (filterComboBox.SelectedIndex > 0)
                {
                    ComboBoxItem selectedItem = (ComboBoxItem)filterComboBox.SelectedItem;
                    sql += $" AND o.order_status_id = {selectedItem.Value}";
                }

                sql += " ORDER BY o.id ASC";

                using (var cmd = new NpgsqlCommand(sql, conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        OrderControl item = new OrderControl();

                        DateTime dt = Convert.ToDateTime(reader["date_of_order"]);

                        item.SetData(
                            Convert.ToInt32(reader["id"]),
                            dt.ToShortDateString(),
                            reader["status_name"].ToString(),
                            reader["point_name"].ToString()
                        );

                        item.Width = ordersFlowPanel.Width - 50;
                        item.Margin = new Padding(10);

                        ordersFlowPanel.Controls.Add(item);
                    }
                }
            }
        }

        private void filterComboBox_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadOrders();
        }

        private void backButton_Click(object sender, EventArgs e)
        {
            MainForm main = new MainForm();
            main.Show();
            this.Close();
        }
    }
}
