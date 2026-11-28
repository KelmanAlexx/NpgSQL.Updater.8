using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Windows.Forms;
using WinFormsApp2;

namespace WinFormsApp1
{
    public partial class MainForm : Form
    {
        public static string rol;
        public MainForm(string name, string role)
        {
            InitializeComponent();
            rol = role;
            pictureBox1.Image = Image.FromFile("C:\\Users\\student\\Desktop\\icon.png");
            if (role == "Администратор")
            {
                this.Text = $"Добро пожаловать, {name}!";
                lblName.Text = name;
            }
            else if (role == "Менеджер")
            {
                this.Text = $"Добро пожаловать, {name}!";
                lblName.Text = name;
                btnAdmin.Hide();
            }
            else if (role == "Авторизированный клиент")
            {
                this.Text = $"Добро пожаловать, {name}!";
                lblName.Text = name;
                btnAdmin.Hide();
                btnManager.Hide();
            }
            else
            {
                btnAdmin.Hide();
                btnManager.Hide();
                lblName.Hide();
                cbSort.Hide();
            }
            this.Text = $"Добро пожаловать, Гость!";
            flowLayoutPanel1.BackColor = ColorTranslator.FromHtml("#BBD9B2");
            cbSort.Items.Clear();
            foreach (SortTypes st in Enum.GetValues(typeof(SortTypes)))
            {
                cbSort.Items.Add(st);
            }
            cbSort.SelectedIndex = 0;
            GetTypes.Initial();
            Main();
        }

        public void Main()
        {
            try
            {
                string search = txtSearch.Text;
                SortTypes st = (SortTypes)cbSort.SelectedItem;
                string[][] main = DBHelper.Start(st, search);
                if (main.Length == 0) {
                    MessageBox.Show("По вашему запросу не найдено ни одного товара!", "Внимание!", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                    return;
                }
                flowLayoutPanel1.Controls.Clear();
                foreach (string[] s in main)
                {
                    plitka pl = new plitka(rol);
                    pl.ImportData(s);
                    flowLayoutPanel1.Controls.Add(pl);
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка получения данных! \nПроверьте связь с базой данных!", "Ошибка!", MessageBoxButtons.OK, MessageBoxIcon.Error);
                return;
            }
        }

        private void cbSort_SelectedIndexChanged(object sender, EventArgs e)
        {
            /*
            if (cbSort.SelectedIndex == 0)
            {
                SortTypes st = SortTypes.id;
                Main(st);
            }
            else if (cbSort.SelectedIndex == 1)
            {
                SortTypes st = SortTypes.name;
                Main(st);
            }
            else if (cbSort.SelectedIndex == 2)
            {
                SortTypes st = SortTypes.price;
                Main(st);
            }
            else if (cbSort.SelectedIndex == 3)
            {
                SortTypes st = SortTypes.discount;
                Main(st);
            }
            else
            {
                MessageBox.Show("Не верный запрос!", "Ошибка!", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            */
        }

        private void pictureBox1_Click(object sender, EventArgs e)
        {

        }

        private void btnManager_Click(object sender, EventArgs e)
        {
            OrdersForm of = new OrdersForm(rol);
            of.Owner = this;
            if (of.ShowDialog() == DialogResult.OK)
            {
                Main();
            }
        }

        private void btnAdmin_Click(object sender, EventArgs e)
        {
            CreateTovarForm ctv = new CreateTovarForm("Create", "");
            ctv.Owner = this;
            if (ctv.ShowDialog() == DialogResult.OK)
            {
                Main();
            }
        }

        private void btnBack_Click(object sender, EventArgs e)
        {
            Main();
        }

        private void btnManager_Click_1(object sender, EventArgs e)
        {
            OrdersForm of = new OrdersForm(rol);
            of.Owner = this;
            if (of.ShowDialog() == DialogResult.OK)
            {
                Main();
            }
        }
    }
}
