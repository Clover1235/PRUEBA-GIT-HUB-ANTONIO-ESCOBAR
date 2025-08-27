using System;
using System.Data;
using MySql.Data.MySqlClient; // Importante: este viene del paquete NuGet MySql.Data

namespace PruebaTecnicaGuatemalaDigital
{
    public class conexionBD
    {
        // Cadena de conexión (ajusta con tus datos reales)
        private static readonly string connec = "Server=localhost;Port=3306;Database=hello-sql;Uid=root;Pwd=1234;";

        public static bool Conectar(out string mensaje)
        {
            mensaje = string.Empty;

            try
            {
                using (MySqlConnection cone = new MySqlConnection(connec))
                {
                    cone.Open();
                    return cone.State == ConnectionState.Open;
                }
            }
            catch (Exception ex)
            {
                mensaje = "Error de conexión: " + ex.Message;
                return false;
            }
        }

        public static MySqlConnection ObtenerConexion()
        {
            MySqlConnection cone = new MySqlConnection(connec);
            cone.Open();
            return cone;
        }
    }
}
