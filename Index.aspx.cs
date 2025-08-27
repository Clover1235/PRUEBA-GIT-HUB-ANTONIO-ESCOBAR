using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PruebaTecnicaGuatemalaDigital
{
    public partial class Index : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!conexionBD.Conectar(out string mensaje))
                {
                    MostrarAlerta(mensaje);
                    return;
                }

                LlenarListaCategorias();
            }
        }

        private void LlenarListaCategorias()
        {
            const string query = @"
                SELECT DISTINCT ca.Nombre AS Categoria
                FROM Venta ven
                INNER JOIN Producto pr ON pr.CodigoProducto = ven.CodigoProducto
                INNER JOIN Categoria ca ON ca.CodigoCategoria = pr.CodigoCategoria
                WHERE YEAR(ven.Fecha) = 2019;";

            DataTable dt = EjecutarConsulta(query);

            lstCategorias.Items.Clear();
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow row in dt.Rows)
                    lstCategorias.Items.Add(row["Categoria"].ToString());
            }
            else
            {
                lstCategorias.Items.Add("No hay categorías disponibles");
            }
        }

        private void LlenarGridProductos(string categoria)
        {
            if (string.IsNullOrEmpty(categoria)) return;

            const string query = @"
                SELECT DISTINCT pr.Nombre AS NombreProducto
                FROM Venta ven
                INNER JOIN Producto pr ON pr.CodigoProducto = ven.CodigoProducto
                INNER JOIN Categoria ca ON ca.CodigoCategoria = pr.CodigoCategoria
                WHERE ca.Nombre = @categoria;";

            SqlParameter[] parametros = { new SqlParameter("@categoria", categoria) };
            DataTable dt = EjecutarConsulta(query, parametros);

            gridProductos.DataSource = dt;
            gridProductos.DataBind();
        }

        private DataTable EjecutarConsulta(string query, SqlParameter[] parametros = null)
        {
            DataTable dt = new DataTable();
            try
            {
                using (SqlConnection conn = conexionBD.ObtenerConexion())
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parametros != null)
                        cmd.Parameters.AddRange(parametros);

                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                        adapter.Fill(dt);
                }
            }
            catch (Exception ex)
            {
                MostrarAlerta("Error al ejecutar consulta: " + ex.Message);
            }
            return dt;
        }

        protected void lstCategorias_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (lstCategorias.SelectedIndex >= 0)
            {
                LlenarGridProductos(lstCategorias.SelectedItem.Text);
            }
        }

        private void MostrarAlerta(string mensaje)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('{mensaje}');", true);
        }
    }
}
