using Npgsql;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace demo26
{
    public partial class AddEditForm : Form
    {
        private static string connectionString = "Host=localhost;Database=bashmaki;Username=postgres;Password=1234";

        private string currentArticle = null;
        private string selectedPhotoName = "";

        public AddEditForm(string articleToEdit = null)
        {
            InitializeComponent();
            currentArticle = articleToEdit;

            categoryCombo.DropDownStyle = ComboBoxStyle.DropDownList;
            typeCombo.DropDownStyle = ComboBoxStyle.DropDownList;
            manufacturerCombo.DropDownStyle = ComboBoxStyle.DropDownList;
            supplierCombo.DropDownStyle = ComboBoxStyle.DropDownList;
            unitCombo.DropDownStyle = ComboBoxStyle.DropDownList;
        }

        private void AddEditForm_Load(object sender, EventArgs e)
        {
            LoadCombo("categories", categoryCombo);
            LoadCombo("shoe_types", typeCombo);
            LoadCombo("manufacturers", manufacturerCombo);
            LoadCombo("suppliers", supplierCombo);
            LoadCombo("units", unitCombo);

            if (currentArticle != null)
            {
                this.Text = "Редактирование товара";
                articleBox.Enabled = false;
                LoadProductData();
            }
            else
            {
                this.Text = "Добавление товара";
            }
        }

        private void LoadCombo(string tableName, ComboBox combo)
        {
            using (var conn = new NpgsqlConnection(connectionString))
            {
                conn.Open();
                string sql = $"SELECT id, name FROM {tableName}";
                using (var cmd = new NpgsqlCommand(sql, conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        combo.Items.Add(new ComboBoxItem
                        {
                            Value = Convert.ToInt32(reader["id"]),
                            Text = reader["name"].ToString()
                        });
                    }
                }
            }
            if (combo.Items.Count > 0) combo.SelectedIndex = 0;
        }

        private void LoadProductData()
        {
            using (var conn = new NpgsqlConnection(connectionString))
            {
                conn.Open();
                var sql = "SELECT * FROM products WHERE article = @article";
                using (var cmd = new NpgsqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("article", currentArticle);
                    using (var reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            articleBox.Text = reader["article"].ToString();
                            nameBox.Text = reader["descryption"].ToString();
                            costBox.Value = Convert.ToDecimal(reader["cost"]);
                            discountBox.Value = Convert.ToInt32(reader["discount"]);
                            countBox.Value = Convert.ToInt32(reader["count"]);

                            SelectComboItem(categoryCombo, Convert.ToInt32(reader["tovar_cathegory_id"]));
                            SelectComboItem(typeCombo, Convert.ToInt32(reader["tovar_type_id"]));
                            SelectComboItem(manufacturerCombo, Convert.ToInt32(reader["proizvoditel_id"]));
                            SelectComboItem(supplierCombo, Convert.ToInt32(reader["postavshik_id"]));
                            SelectComboItem(unitCombo, Convert.ToInt32(reader["unitofmeasure_id"]));

                            string photoName = reader["photo"].ToString();
                            if (!string.IsNullOrEmpty(photoName))
                            {
                                selectedPhotoName = photoName;
                                string path = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "photos", photoName);
                                if (File.Exists(path)) productImage.Image = Image.FromFile(path);
                                imageLabel.Text = photoName;
                            }
                        }
                    }
                }
            }
        }

        private void SelectComboItem(ComboBox combo, int id)
        {
            foreach (ComboBoxItem item in combo.Items)
            {
                if (item.Value == id)
                {
                    combo.SelectedItem = item;
                    break;
                }
            }
        }

        private void imageButton_Click(object sender, EventArgs e)
        {
            OpenFileDialog ofd = new OpenFileDialog();
            ofd.Filter = "Image Files|*.jpg;*.jpeg;*.png;";
            if (ofd.ShowDialog() == DialogResult.OK)
            {
                productImage.Image = Image.FromFile(ofd.FileName);
                selectedPhotoName = Path.GetFileName(ofd.FileName);
                imageLabel.Text = selectedPhotoName;

                string destPath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "photos", selectedPhotoName);
                if (!File.Exists(destPath))
                {
                    File.Copy(ofd.FileName, destPath);
                }
            }
        }

        private void saveButton_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(articleBox.Text) || string.IsNullOrWhiteSpace(nameBox.Text))
            {
                MessageBox.Show("Заполните артикул и описание!");
                return;
            }

            using (var conn = new NpgsqlConnection(connectionString))
            {
                conn.Open();
                string sql;

                if (currentArticle == null) 
                {
                    sql = @"INSERT INTO products 
                            (article, descryption, cost, discount, count, tovar_cathegory_id, tovar_type_id, proizvoditel_id, postavshik_id, unitofmeasure_id, photo) 
                            VALUES 
                            (@art, @descr, @cost, @disc, @count, @cat, @type, @manuf, @supp, @unit, @photo)";
                }
                else 
                {
                    sql = @"UPDATE products SET 
                            descryption = @descr, cost = @cost, discount = @disc, count = @count, 
                            tovar_cathegory_id = @cat, tovar_type_id = @type, proizvoditel_id = @manuf, 
                            postavshik_id = @supp, unitofmeasure_id = @unit, photo = @photo
                            WHERE article = @art";
                }

                using (var cmd = new NpgsqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("art", articleBox.Text);
                    cmd.Parameters.AddWithValue("descr", nameBox.Text);
                    cmd.Parameters.AddWithValue("cost", (int)costBox.Value);
                    cmd.Parameters.AddWithValue("disc", (int)discountBox.Value);
                    cmd.Parameters.AddWithValue("count", (int)countBox.Value);

                    cmd.Parameters.AddWithValue("cat", ((ComboBoxItem)categoryCombo.SelectedItem).Value);
                    cmd.Parameters.AddWithValue("type", ((ComboBoxItem)typeCombo.SelectedItem).Value);
                    cmd.Parameters.AddWithValue("manuf", ((ComboBoxItem)manufacturerCombo.SelectedItem).Value);
                    cmd.Parameters.AddWithValue("supp", ((ComboBoxItem)supplierCombo.SelectedItem).Value);
                    cmd.Parameters.AddWithValue("unit", ((ComboBoxItem)unitCombo.SelectedItem).Value);

                    cmd.Parameters.AddWithValue("photo", selectedPhotoName);

                    try
                    {
                        cmd.ExecuteNonQuery();
                        MessageBox.Show("Сохранено!");
                        this.Close();
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show("Ошибка сохранения: " + ex.Message);
                    }
                }
            }
        }
    }
}

public class ComboBoxItem
{
    public string Text { get; set; }
    public int Value { get; set; }
    public override string ToString() { return Text; }
}
