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
using System.Xml;

namespace demo26
{
    public partial class ProductControl : UserControl
    {
        private static string connectionString = "Host=localhost;Database=bashmaki;Username=postgres;Password=1234";

        public string ProductArticle { get; private set; }

        public ProductControl()
        {
            InitializeComponent();
        }

        public void SetData(string productArticle, string description, string category,
            string type, string manufacturer, string supplier, decimal price, int discount, int quantity, string photo)
        {
            this.ProductArticle = productArticle;

            bdCategoryLbl.Text = category;
            bdTovarTypeLbl.Text = type;
            bdProizboditelLbl.Text = manufacturer;
            bdPostavshikLbl.Text = supplier;
            bdArticleLbl.Text = productArticle;
            discryptionLbl.Text = $"Описание: {description}";
            bdCountLbl.Text = quantity.ToString();

            if (discount > 0)
            {
                decimal newPrice = price - (price * discount / 100);

                bdCostLbl.Text = price.ToString("F2");
                bdCostLbl.Font = new Font(bdCostLbl.Font, FontStyle.Strikeout);

                bdDiscountLbl.Text = $"{newPrice:F2} руб. ({discount}%)";
            }
            else
            {
                bdCostLbl.Text = price.ToString("F2") + " руб.";
                bdCostLbl.Font = new Font(bdCostLbl.Font, FontStyle.Regular);
                bdDiscountLbl.Text = "Нет";
            }

            try
            {
                string projectPath = AppDomain.CurrentDomain.BaseDirectory;
                string photoPath = Path.Combine(projectPath, "photos", photo);
                string placeholderPath = Path.Combine(projectPath, "picture.png");

                if (!string.IsNullOrEmpty(photo) && File.Exists(photoPath))
                {
                    pictureBox36.Image = Image.FromFile(photoPath);
                }
                else if (File.Exists(placeholderPath))
                {
                    pictureBox36.Image = Image.FromFile(placeholderPath);
                }
            }
            catch {}

            if (Program.CurrentRole == 1)
            {
                deleteBtn.Visible = true;
                editBtn.Visible = true;
            }
            else
            {
                deleteBtn.Visible = false;
                editBtn.Visible = false;
            }

            this.BackColor = Color.White;
            if (discount > 15)
            {
                this.BackColor = ColorTranslator.FromHtml("#B2D8B2");
            }
            if (quantity == 0)
            {
                this.BackColor = Color.LightGray; 
            }
        }

        private void deleteButton_Click(object sender, EventArgs e)
        {
            if (MessageBox.Show("Вы уверены, что хотите удалить этот товар?", "Подтверждение", MessageBoxButtons.YesNo, MessageBoxIcon.Warning) == DialogResult.Yes)
            {
                try
                {
                    using (var conn = new NpgsqlConnection(connectionString))
                    {
                        conn.Open();
                        string sql = "DELETE FROM products WHERE article = @article";
                        var cmd = new NpgsqlCommand(sql, conn);
                        cmd.Parameters.AddWithValue("@article", this.ProductArticle);
                        cmd.ExecuteNonQuery();
                    }
                    MessageBox.Show("Товар успешно удален!");
                    this.Visible = false;
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Ошибка при удалении товара: " + ex.Message);
                }
            }
        }

        private void editButton_Click(object sender, EventArgs e)
        {
            AddEditForm form = new AddEditForm(this.ProductArticle);
            form.ShowDialog();

            if (this.Parent != null && this.Parent.Parent is MainForm mainForm)
            {
                mainForm.UpdateProducts();
            }
        }
    }
}
