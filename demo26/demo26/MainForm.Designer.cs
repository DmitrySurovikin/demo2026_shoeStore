namespace demo26
{
    partial class MainForm
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            System.ComponentModel.ComponentResourceManager resources = new System.ComponentModel.ComponentResourceManager(typeof(MainForm));
            this.flowLayoutPanel1 = new System.Windows.Forms.FlowLayoutPanel();
            this.createTovarBtn = new System.Windows.Forms.Button();
            this.disableCheckBox = new System.Windows.Forms.CheckBox();
            this.userLbl = new System.Windows.Forms.Label();
            this.backBtn = new System.Windows.Forms.Button();
            this.pictureBox1 = new System.Windows.Forms.PictureBox();
            this.radioBtnASC = new System.Windows.Forms.RadioButton();
            this.radioBtnDESC = new System.Windows.Forms.RadioButton();
            this.searchBtn = new System.Windows.Forms.Button();
            this.cathegoryLbl = new System.Windows.Forms.Label();
            this.searchBox = new System.Windows.Forms.TextBox();
            this.ordersBtn = new System.Windows.Forms.Button();
            ((System.ComponentModel.ISupportInitialize)(this.pictureBox1)).BeginInit();
            this.SuspendLayout();
            // 
            // flowLayoutPanel1
            // 
            this.flowLayoutPanel1.AutoScroll = true;
            this.flowLayoutPanel1.BackColor = System.Drawing.Color.Chartreuse;
            this.flowLayoutPanel1.FlowDirection = System.Windows.Forms.FlowDirection.TopDown;
            this.flowLayoutPanel1.Location = new System.Drawing.Point(244, 12);
            this.flowLayoutPanel1.Name = "flowLayoutPanel1";
            this.flowLayoutPanel1.Size = new System.Drawing.Size(949, 634);
            this.flowLayoutPanel1.TabIndex = 0;
            this.flowLayoutPanel1.WrapContents = false;
            // 
            // createTovarBtn
            // 
            this.createTovarBtn.BackColor = System.Drawing.Color.MediumSpringGreen;
            this.createTovarBtn.FlatStyle = System.Windows.Forms.FlatStyle.Popup;
            this.createTovarBtn.Font = new System.Drawing.Font("Times New Roman", 18F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(204)));
            this.createTovarBtn.Location = new System.Drawing.Point(11, 548);
            this.createTovarBtn.Name = "createTovarBtn";
            this.createTovarBtn.Size = new System.Drawing.Size(216, 35);
            this.createTovarBtn.TabIndex = 24;
            this.createTovarBtn.Text = "Добавить";
            this.createTovarBtn.UseVisualStyleBackColor = false;
            this.createTovarBtn.Click += new System.EventHandler(this.addButton_Click);
            // 
            // disableCheckBox
            // 
            this.disableCheckBox.AutoSize = true;
            this.disableCheckBox.Font = new System.Drawing.Font("Times New Roman", 12F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(204)));
            this.disableCheckBox.Location = new System.Drawing.Point(11, 334);
            this.disableCheckBox.Name = "disableCheckBox";
            this.disableCheckBox.Size = new System.Drawing.Size(232, 23);
            this.disableCheckBox.TabIndex = 23;
            this.disableCheckBox.Text = "Убрать те, которых сейчас нет";
            this.disableCheckBox.UseVisualStyleBackColor = true;
            this.disableCheckBox.CheckedChanged += new System.EventHandler(this.inStockCheckBox_CheckedChanged);
            // 
            // userLbl
            // 
            this.userLbl.AutoEllipsis = true;
            this.userLbl.Font = new System.Drawing.Font("Times New Roman", 8.25F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(204)));
            this.userLbl.Location = new System.Drawing.Point(88, 12);
            this.userLbl.Name = "userLbl";
            this.userLbl.Size = new System.Drawing.Size(148, 105);
            this.userLbl.TabIndex = 22;
            // 
            // backBtn
            // 
            this.backBtn.BackColor = System.Drawing.Color.MediumSpringGreen;
            this.backBtn.FlatStyle = System.Windows.Forms.FlatStyle.Popup;
            this.backBtn.Font = new System.Drawing.Font("Times New Roman", 18F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(204)));
            this.backBtn.Location = new System.Drawing.Point(12, 589);
            this.backBtn.Name = "backBtn";
            this.backBtn.Size = new System.Drawing.Size(216, 35);
            this.backBtn.TabIndex = 21;
            this.backBtn.Text = "Выход";
            this.backBtn.UseVisualStyleBackColor = false;
            this.backBtn.Click += new System.EventHandler(this.backButton_Click);
            // 
            // pictureBox1
            // 
            this.pictureBox1.Image = ((System.Drawing.Image)(resources.GetObject("pictureBox1.Image")));
            this.pictureBox1.Location = new System.Drawing.Point(12, 12);
            this.pictureBox1.Name = "pictureBox1";
            this.pictureBox1.Size = new System.Drawing.Size(70, 66);
            this.pictureBox1.SizeMode = System.Windows.Forms.PictureBoxSizeMode.StretchImage;
            this.pictureBox1.TabIndex = 20;
            this.pictureBox1.TabStop = false;
            // 
            // radioBtnASC
            // 
            this.radioBtnASC.AutoSize = true;
            this.radioBtnASC.Location = new System.Drawing.Point(11, 363);
            this.radioBtnASC.Name = "radioBtnASC";
            this.radioBtnASC.Size = new System.Drawing.Size(128, 23);
            this.radioBtnASC.TabIndex = 19;
            this.radioBtnASC.TabStop = true;
            this.radioBtnASC.Text = "Возростание  ↑";
            this.radioBtnASC.UseVisualStyleBackColor = true;
            this.radioBtnASC.CheckedChanged += new System.EventHandler(this.priceAscRadioButton_CheckedChanged);
            // 
            // radioBtnDESC
            // 
            this.radioBtnDESC.AutoSize = true;
            this.radioBtnDESC.Location = new System.Drawing.Point(11, 392);
            this.radioBtnDESC.Name = "radioBtnDESC";
            this.radioBtnDESC.Size = new System.Drawing.Size(111, 23);
            this.radioBtnDESC.TabIndex = 18;
            this.radioBtnDESC.TabStop = true;
            this.radioBtnDESC.Text = "Убывание  ↓";
            this.radioBtnDESC.UseVisualStyleBackColor = true;
            this.radioBtnDESC.CheckedChanged += new System.EventHandler(this.priceDescRadioButton_CheckedChanged);
            // 
            // searchBtn
            // 
            this.searchBtn.BackColor = System.Drawing.Color.MediumSpringGreen;
            this.searchBtn.FlatStyle = System.Windows.Forms.FlatStyle.Popup;
            this.searchBtn.Font = new System.Drawing.Font("Times New Roman", 18F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(204)));
            this.searchBtn.Location = new System.Drawing.Point(12, 171);
            this.searchBtn.Name = "searchBtn";
            this.searchBtn.Size = new System.Drawing.Size(216, 35);
            this.searchBtn.TabIndex = 17;
            this.searchBtn.Text = "Поиск";
            this.searchBtn.UseVisualStyleBackColor = false;
            // 
            // cathegoryLbl
            // 
            this.cathegoryLbl.Font = new System.Drawing.Font("Times New Roman", 12F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(204)));
            this.cathegoryLbl.Location = new System.Drawing.Point(8, 280);
            this.cathegoryLbl.Name = "cathegoryLbl";
            this.cathegoryLbl.Size = new System.Drawing.Size(121, 19);
            this.cathegoryLbl.TabIndex = 16;
            this.cathegoryLbl.Text = "Сортировка:";
            // 
            // searchBox
            // 
            this.searchBox.BackColor = System.Drawing.Color.White;
            this.searchBox.BorderStyle = System.Windows.Forms.BorderStyle.FixedSingle;
            this.searchBox.Font = new System.Drawing.Font("Times New Roman", 14.25F);
            this.searchBox.Location = new System.Drawing.Point(12, 136);
            this.searchBox.Name = "searchBox";
            this.searchBox.Size = new System.Drawing.Size(216, 29);
            this.searchBox.TabIndex = 15;
            this.searchBox.TextChanged += new System.EventHandler(this.searchBox_TextChanged);
            // 
            // ordersBtn
            // 
            this.ordersBtn.BackColor = System.Drawing.Color.MediumSpringGreen;
            this.ordersBtn.FlatStyle = System.Windows.Forms.FlatStyle.Popup;
            this.ordersBtn.Font = new System.Drawing.Font("Times New Roman", 18F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(204)));
            this.ordersBtn.Location = new System.Drawing.Point(11, 456);
            this.ordersBtn.Name = "ordersBtn";
            this.ordersBtn.Size = new System.Drawing.Size(216, 35);
            this.ordersBtn.TabIndex = 24;
            this.ordersBtn.Text = "Заказы";
            this.ordersBtn.UseVisualStyleBackColor = false;
            this.ordersBtn.Click += new System.EventHandler(this.ordersBtn_Click);
            // 
            // MainForm
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(9F, 19F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.BackColor = System.Drawing.Color.White;
            this.ClientSize = new System.Drawing.Size(1200, 658);
            this.Controls.Add(this.pictureBox1);
            this.Controls.Add(this.ordersBtn);
            this.Controls.Add(this.createTovarBtn);
            this.Controls.Add(this.disableCheckBox);
            this.Controls.Add(this.userLbl);
            this.Controls.Add(this.backBtn);
            this.Controls.Add(this.radioBtnASC);
            this.Controls.Add(this.radioBtnDESC);
            this.Controls.Add(this.searchBtn);
            this.Controls.Add(this.cathegoryLbl);
            this.Controls.Add(this.searchBox);
            this.Controls.Add(this.flowLayoutPanel1);
            this.Font = new System.Drawing.Font("Times New Roman", 12F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(204)));
            this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
            this.Margin = new System.Windows.Forms.Padding(4);
            this.Name = "MainForm";
            this.Text = "Каталог товаров";
            this.Load += new System.EventHandler(this.MainForm_Load);
            ((System.ComponentModel.ISupportInitialize)(this.pictureBox1)).EndInit();
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.FlowLayoutPanel flowLayoutPanel1;
        private System.Windows.Forms.Button createTovarBtn;
        private System.Windows.Forms.CheckBox disableCheckBox;
        public System.Windows.Forms.Label userLbl;
        private System.Windows.Forms.Button backBtn;
        private System.Windows.Forms.PictureBox pictureBox1;
        private System.Windows.Forms.RadioButton radioBtnASC;
        private System.Windows.Forms.RadioButton radioBtnDESC;
        private System.Windows.Forms.Button searchBtn;
        public System.Windows.Forms.Label cathegoryLbl;
        private System.Windows.Forms.TextBox searchBox;
        private System.Windows.Forms.Button ordersBtn;
    }
}