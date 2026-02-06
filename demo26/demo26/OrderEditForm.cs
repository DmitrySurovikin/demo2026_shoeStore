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
    public partial class OrderEditForm : Form
    {
        private static string connectionString = "Host=localhost;Database=bashmaki;Username=postgres;Password=1234";
        private int _orderId;

        public OrderEditForm(int orderId)
        {
            InitializeComponent();
            _orderId = orderId;
            this.Text = $"Заказ №{orderId}";
        }

        private void OrderEditForm_Load(object sender, EventArgs e)
        {
            LoadStatuses();
            LoadCurrentOrderData();
        }

        private void LoadStatuses()
        {
            using (var conn = new NpgsqlConnection(connectionString))
            {
                conn.Open();
                var sql = "SELECT id, name FROM statuses";
                using (var cmd = new NpgsqlCommand(sql, conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        statusCombo.Items.Add(new ComboBoxItem
                        {
                            Value = Convert.ToInt32(reader["id"]),
                            Text = reader["name"].ToString()
                        });
                    }
                }
            }
        }

        private void LoadCurrentOrderData()
        {
            using (var conn = new NpgsqlConnection(connectionString))
            {
                conn.Open();
                var sql = "SELECT order_status_id, date_of_delivery FROM customer_orders WHERE id = @id";
                using (var cmd = new NpgsqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("id", _orderId);
                    using (var reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            int statusId = Convert.ToInt32(reader["order_status_id"]);
                            DateTime deliveryDate = Convert.ToDateTime(reader["date_of_delivery"]);

                            deliveryDatePicker.Value = deliveryDate;

                            foreach (ComboBoxItem item in statusCombo.Items)
                            {
                                if (item.Value == statusId)
                                {
                                    statusCombo.SelectedItem = item;
                                    break;
                                }
                            }
                        }
                    }
                }
            }
        }

        private void saveButton_Click(object sender, EventArgs e)
        {
            using (var conn = new NpgsqlConnection(connectionString))
            {
                conn.Open();
                var sql = @"UPDATE customer_orders 
                            SET order_status_id = @status, date_of_delivery = @date 
                            WHERE id = @id";

                using (var cmd = new NpgsqlCommand(sql, conn))
                {
                    int selectedStatusId = ((ComboBoxItem)statusCombo.SelectedItem).Value;

                    cmd.Parameters.AddWithValue("status", selectedStatusId);
                    cmd.Parameters.AddWithValue("date", deliveryDatePicker.Value);
                    cmd.Parameters.AddWithValue("id", _orderId);

                    cmd.ExecuteNonQuery();
                }
            }
            MessageBox.Show("Заказ обновлен!");
            this.Close();
        }
    }
}