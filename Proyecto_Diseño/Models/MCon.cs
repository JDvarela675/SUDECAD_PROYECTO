namespace Proyecto_Diseño.Models
{
    public class MCon
    {
        public int IDCons { get; set; }
        public string NumeroCuenta { get; set; }   // CHAR(11)
        public string Estudiante { get; set; }     // VARCHAR(100)
        public DateTime Fecha { get; set; }        // DATE
        public TimeSpan Hora { get; set; }         // TIME(0)
    }
}
