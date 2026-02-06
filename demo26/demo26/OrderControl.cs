using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Reflection.Emit;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace demo26
{
    public partial class OrderControl : UserControl
    {
        public int OrderId { get; private set; } 

        public OrderControl()
        {
            InitializeComponent();
        }

        public void SetData(int orderId, string date, string status, string point)
        {
            this.OrderId = orderId;

            idLbl.Text = orderId.ToString();
            dateLbl.Text = date;
            statusLbl.Text = status;
            pointLbl.Text = point;

            if (status == "Новый")
            {
                this.BackColor = Color.FromArgb(255, 255, 200);
            }
            else if (status == "Завершен")
            {
                this.BackColor = Color.White;
            }
            else
            {
                this.BackColor = Color.White;
            }

            if (Program.CurrentRole == 1 || Program.CurrentRole == 2)
            {
                editBtn.Visible = true;
            }
            else
            {
                editBtn.Visible = false;
            }
        }

        private void editButton_Click(object sender, EventArgs e)
        {
            OrderEditForm form = new OrderEditForm(this.OrderId);
            form.ShowDialog();

            if (this.Parent != null && this.Parent.Parent is OrdersForm parentForm)
            {
                parentForm.Close();
                new OrdersForm().Show();
            }
        }
    }
}
