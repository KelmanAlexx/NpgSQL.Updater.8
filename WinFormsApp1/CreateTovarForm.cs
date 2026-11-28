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
using System.Xml.Linq;
using WinFormsApp1;

namespace WinFormsApp2
{
    public partial class CreateTovarForm : Form
    {
        static string connectionString = DBHelper.connectionString;
        static string type = "Create";
        static string art = "";
        public CreateTovarForm(string inputType, string Art)
        {
            InitializeComponent();
            switch (inputType)
            {
                case "Edit":
                    this.Text = "Изменение товара";
                    lblText.Text = "Изменение товара";
                    type = "Edit";
                    btnCreate.Text = "Изменить";
                    break;
                default:
                    this.Text = "Создание товара";
                    break;
            }
            cbName.Items.Clear();
            foreach (string pt in GetTypes.ProductType)
            {
                cbName.Items.Add(pt);
            }
            cbName.SelectedIndex = 0;
            cbIzmer.Items.Clear();
            foreach (string pu in GetTypes.ProductUnits)
            {
                cbIzmer.Items.Add(pu);
            }
            cbIzmer.SelectedIndex = 0;
            cbSupp.Items.Clear();
            foreach (string ps in GetTypes.ProductSupplyers)
            {
                cbSupp.Items.Add(ps);
            }
            cbSupp.SelectedIndex = 0;
            cbManu.Items.Clear();
            foreach (string pm in GetTypes.ProductManufacturers)
            {
                cbManu.Items.Add(pm);
            }
            cbManu.SelectedIndex = 0;
            cbCat.Items.Clear();
            foreach (string pc in GetTypes.ProductCategory)
            {
                cbCat.Items.Add(pc);
            }
            cbCat.SelectedIndex = 0;
        }

        public void Create(string articule, string name, string value, decimal price, string supplyer, string manufacturer, string category, int discount, int units, string description, string photo)
        {
            string sqlQueryCreate = "INSERT INTO products (articule, fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_stock, description, photo) SELECT @Articule, t.id, u.id, @Price, s.id, m.id, c.id, @Discount, @Units, @Description, @Photo FROM product_type t, product_units u, product_supplyers s, product_manufacturers m, product_category c WHERE t.type = @Name AND u.name = @Value AND s.name = @Supplyer AND m.name = @Manufacturer AND c.name = @Category;";
            string sqlQueryEdit = "UPDATE products p SET fk_name = t.id,fk_units = u.id,price = @Price,fk_supplyer = s.id,fk_manufacturer = m.id,fk_category = c.id,discount = @Discount,in_stock = @Units,description = @Description,photo = @Photo FROM product_type t, product_units u, product_supplyers s, product_manufacturers m, product_category c WHERE p.articule = @Articule AND t.type = @Name AND u.name = @Value AND s.name = @Supplyer AND m.name = @Manufacturer AND c.name = @Category;";
            string sqlQuery = "";
            if (type == "Create")
            {
                sqlQuery = sqlQueryCreate;
            }
            else
            {
                sqlQuery = sqlQueryEdit;
            }
            try
            {
                using (var conn = new NpgsqlConnection(connectionString))
                {
                    conn.Open();
                    using (var cmd = new NpgsqlCommand(sqlQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@Articule", articule);
                        cmd.Parameters.AddWithValue("@Name", name);
                        cmd.Parameters.AddWithValue("@Value", value);
                        cmd.Parameters.AddWithValue("@Price", price);
                        cmd.Parameters.AddWithValue("@Supplyer", supplyer);
                        cmd.Parameters.AddWithValue("@Manufacturer", manufacturer);
                        cmd.Parameters.AddWithValue("@Category", category);
                        cmd.Parameters.AddWithValue("@Discount", discount);
                        cmd.Parameters.AddWithValue("@Units", units);
                        cmd.Parameters.AddWithValue("@Description", description);
                        cmd.Parameters.AddWithValue("@Photo", photo);

                        cmd.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                string temp = "";
                switch (type)
                {
                    case "Edit":
                        temp = "изменения";
                        break;
                    default:
                        temp = "добавления";
                        break;
                }
                MessageBox.Show($"{ex}", $"Ошибка {temp}!", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        public void EditDataImport(string articule, string name, string value, decimal price, string supplyer, string manufacturer, string category, int discount, int units, string description, string photo)
        {
            lblText.Text = "Изменение товара " + articule;
            art = articule;
            tbArt.Text = articule;
            cbName.Text = name;
            cbIzmer.Text = value;
            tbPrice.Text = price.ToString();
            cbSupp.Text = supplyer;
            cbManu.Text = manufacturer;
            cbCat.Text = category;
            tbDisc.Text = discount.ToString();
            tbUnits.Text = units.ToString();
            tbDesc.Text = description;
            tbPhoto.Text = photo;
        }

        private void label2_Click(object sender, EventArgs e)
        {

        }

        private void CreateTovarForm_Load(object sender, EventArgs e)
        {

        }

        private void btnCreate_Click(object sender, EventArgs e)
        {
            try
            {
                string articule = tbArt.Text;
                string name = GetTypes.Search("typ", cbName.SelectedIndex);
                string value = GetTypes.Search("uni", cbIzmer.SelectedIndex);
                decimal price = decimal.Parse(tbPrice.Text);
                string supplyer = GetTypes.Search("sup", cbSupp.SelectedIndex);
                string manufacturer = GetTypes.Search("man", cbManu.SelectedIndex);
                string category = GetTypes.Search("cat", cbCat.SelectedIndex);
                int units = int.Parse(tbUnits.Text);
                int discount = int.Parse(tbDisc.Text);
                string photo = tbPhoto.Text;
                string description = tbDesc.Text;
                Create(articule, name, value, price, supplyer, manufacturer, category, discount, units, description, photo);
                MessageBox.Show($"Запись произошла успешно!", "Успешно!", MessageBoxButtons.OK, MessageBoxIcon.Information);
                this.Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Проверьте введённые данные на валидность!\n{ex}", "Ошибка запроса!", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }

        }

        private void tbManu_TextChanged(object sender, EventArgs e)
        {

        }

        private void tbPhoto_TextChanged(object sender, EventArgs e)
        {

        }

        private void comboBox1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}
