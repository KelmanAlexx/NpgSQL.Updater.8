using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using System.Xml.Linq;
using static System.ComponentModel.Design.ObjectSelectorEditor;

namespace WinFormsApp1
{
    public enum SortTypes
    {
        id = 0,
        name = 1,
        price = 2,
        discount = 3,
        articule = 4
    }
    public static class SortTypeHelper
    {
        public static string GetCommand(SortTypes inputType, string inputSearch)
        {
            switch (inputType)
            {
                case SortTypes.id:
                    return $"SELECT p.articule, t.type AS name, u.name AS value, p.price, s.name AS supplyer, m.name AS manufacturer, c.name AS category, p.discount, p.in_stock AS units, p.description, p.photo FROM products p  INNER JOIN product_type t ON p.fk_name = t.id INNER JOIN product_units u ON p.fk_units = u.id INNER JOIN product_supplyers s ON p.fk_supplyer = s.id INNER JOIN product_manufacturers m ON p.fk_manufacturer = m.id INNER JOIN product_category c ON p.fk_category = c.id WHERE t.type ILIKE '%{inputSearch}%';";
                case SortTypes.name:
                    return $"SELECT p.articule, t.type AS name, u.name AS value, p.price, s.name AS supplyer, m.name AS manufacturer, c.name AS category, p.discount, p.in_stock AS units, p.description, p.photo FROM products p  INNER JOIN product_type t ON p.fk_name = t.id INNER JOIN product_units u ON p.fk_units = u.id INNER JOIN product_supplyers s ON p.fk_supplyer = s.id INNER JOIN product_manufacturers m ON p.fk_manufacturer = m.id INNER JOIN product_category c ON p.fk_category = c.id WHERE t.type ILIKE '%{inputSearch}%' ORDER BY t.type;";
                case SortTypes.price:
                    return $"SELECT p.articule, t.type AS name, u.name AS value, p.price, s.name AS supplyer, m.name AS manufacturer, c.name AS category, p.discount, p.in_stock AS units, p.description, p.photo FROM products p  INNER JOIN product_type t ON p.fk_name = t.id INNER JOIN product_units u ON p.fk_units = u.id INNER JOIN product_supplyers s ON p.fk_supplyer = s.id INNER JOIN product_manufacturers m ON p.fk_manufacturer = m.id INNER JOIN product_category c ON p.fk_category = c.id WHERE t.type ILIKE '%{inputSearch}%' ORDER BY p.price - p.price * (p.discount / 100);";
                case SortTypes.discount:
                    return $"SELECT p.articule, t.type AS name, u.name AS value, p.price, s.name AS supplyer, m.name AS manufacturer, c.name AS category, p.discount, p.in_stock AS units, p.description, p.photo FROM products p  INNER JOIN product_type t ON p.fk_name = t.id INNER JOIN product_units u ON p.fk_units = u.id INNER JOIN product_supplyers s ON p.fk_supplyer = s.id INNER JOIN product_manufacturers m ON p.fk_manufacturer = m.id INNER JOIN product_category c ON p.fk_category = c.id WHERE t.type ILIKE '%{inputSearch}%' ORDER BY p.discount DESC;";
                case SortTypes.articule:
                    return $"SELECT p.articule, t.type AS name, u.name AS value, p.price, s.name AS supplyer, m.name AS manufacturer, c.name AS category, p.discount, p.in_stock AS units, p.description, p.photo FROM products p  INNER JOIN product_type t ON p.fk_name = t.id INNER JOIN product_units u ON p.fk_units = u.id INNER JOIN product_supplyers s ON p.fk_supplyer = s.id INNER JOIN product_manufacturers m ON p.fk_manufacturer = m.id INNER JOIN product_category c ON p.fk_category = c.id WHERE p.articule ILIKE '%{inputSearch}%' ORDER BY p.articule DESC;";
                default:
                    MessageBox.Show("Не верный параметр сортировки! \nПараметр сортировки или поиска был выбран не верно! \nПрименён стандартный парметр по умолчанию!", "Ошибка при запросе к базе данных!", MessageBoxButtons.OK, MessageBoxIcon.Error);
                    return $"SELECT p.articule, t.type AS name, u.name AS value, p.price, s.name AS supplyer, m.name AS manufacturer, c.name AS category, p.discount, p.in_stock AS units, p.description, p.photo FROM products p  INNER JOIN product_type t ON p.fk_name = t.id INNER JOIN product_units u ON p.fk_units = u.id INNER JOIN product_supplyers s ON p.fk_supplyer = s.id INNER JOIN product_manufacturers m ON p.fk_manufacturer = m.id INNER JOIN product_category c ON p.fk_category = c.id;";
            }
        }
    }

    public static class GetTypes
    {
        public static readonly List<string> ProductCategory = new List<string>();
        public static readonly List<string> ProductManufacturers = new List<string>();
        public static readonly List<string> ProductSupplyers = new List<string>();
        public static readonly List<string> ProductType = new List<string>();
        public static readonly List<string> ProductUnits = new List<string>();

        public static readonly List<string> UsersRoles = new List<string>();

        public static readonly List<string> OrderStatus = new List<string>();

        public static void Initial()
        {
            string[] OrdStat = DBHelper.tableGet("SELECT name FROM order_status ORDER BY id ASC;");
            foreach (string item in OrdStat)
            {
                OrderStatus.Add(item);
            }
            string[] UsRoles = DBHelper.tableGet("SELECT role FROM user_roles ORDER BY id ASC;");
            foreach (string item in UsRoles)
            {
                UsersRoles.Add(item);
            }
            string[] ProdCat = DBHelper.tableGet("SELECT name FROM product_category ORDER BY id ASC;");
            foreach (string item in ProdCat)
            {
                ProductCategory.Add(item);
            }
            string[] ProdMan = DBHelper.tableGet("SELECT name FROM product_manufacturers ORDER BY id ASC;");
            foreach (string item in ProdMan)
            {
                ProductManufacturers.Add(item);
            }
            string[] ProdSup = DBHelper.tableGet("SELECT name FROM product_supplyers ORDER BY id ASC;");
            foreach (string item in ProdSup)
            {
                ProductSupplyers.Add(item);
            }
            string[] ProdTyp = DBHelper.tableGet("SELECT type FROM product_type ORDER BY id ASC;");
            foreach (string item in ProdTyp)
            {
                ProductType.Add(item);
            }
            string[] ProdUni = DBHelper.tableGet("SELECT name FROM product_units ORDER BY id ASC;");
            foreach (string item in ProdUni)
            {
                ProductUnits.Add(item);
            }
        }

        public static string Search(string type, int item)
        {
            switch (type)
            {
                case "man":
                    return ProductManufacturers[item];
                    break;
                case "sup":
                    return ProductSupplyers[item];
                    break;
                case "cat":
                    return ProductCategory[item];
                    break;  
                case "uni":
                    return ProductUnits[item];
                    break;
                case "typ":
                    return ProductType[item];
                    break;
                default:
                    return "";
                    break;
            }
        }
    }
}
