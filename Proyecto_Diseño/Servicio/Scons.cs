using Dapper;

namespace Proyecto_Diseño.NewFolder
{
    public class Scons
    {

        public string cadena = "workstation id=DB20222000646.mssql.somee.com;packet size=4096;user id=jdvarelas_SQLLogin_3;pwd=in7xrjht5v;data source=DB20222000646.mssql.somee.com;persist security info=False;initial catalog=DB20222000646;TrustServerCertificate=True";

        string mostrar = @"select * from Consulta";

        public IEnumerable<Models.MCon> Seleccionar()
        {
            using (Microsoft.Data.SqlClient.SqlConnection con = new Microsoft.Data.SqlClient.SqlConnection(cadena))
            {
                return con.Query<Models.MCon>(mostrar).ToList();
            }
        }
    }
        }
    

