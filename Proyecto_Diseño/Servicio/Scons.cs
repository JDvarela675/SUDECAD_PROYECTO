using Dapper;
using Proyecto_Diseño.Models;

namespace Proyecto_Diseño.NewFolder
{
    public class Scons
    {

        public string cadena = "workstation id=DB20222000646.mssql.somee.com;packet size=4096;user id=jdvarelas_SQLLogin_3;pwd=in7xrjht5v;data source=DB20222000646.mssql.somee.com;persist security info=False;initial catalog=DB20222000646;TrustServerCertificate=True";

        string mostrar = @"select * from Consulta";
        string insertar = @"insert into Consulta (NumeroCuenta, Estudiante, Fecha, Hora) values (@NumeroCuenta, @Estudiante, @Fecha, @Hora)";

        public IEnumerable<Models.MCon> Seleccionar()
        {
            using (Microsoft.Data.SqlClient.SqlConnection con = new Microsoft.Data.SqlClient.SqlConnection(cadena))
            {
                return con.Query<Models.MCon>(mostrar).ToList();
            }
        }

        public IEnumerable<Models.MCon> Buscar(string buscar)
        {
            using (Microsoft.Data.SqlClient.SqlConnection con = new Microsoft.Data.SqlClient.SqlConnection(cadena))
            {
                string sql = @"select * from Consulta
                                where NumeroCuenta like @buscar
                                or convert(varchar(10), Fecha, 103) like @buscar
                                or convert(varchar(10), Fecha, 120) like @buscar";

                return con.Query<Models.MCon>(sql, new { buscar = $"%{buscar.Trim()}%" }).ToList();
            }
        }

        public void Insertar(MCon obj)
        {
            using (Microsoft.Data.SqlClient.SqlConnection con = new Microsoft.Data.SqlClient.SqlConnection(cadena))
            {
                con.Execute(insertar, new
                {
                    obj.NumeroCuenta,
                    obj.Estudiante,
                    Fecha = obj.Fecha.Date,
                    obj.Hora
                });
            }
        }
    }
}
    

