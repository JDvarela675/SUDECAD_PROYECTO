using Microsoft.AspNetCore.Mvc;
using Proyecto_Diseño.Models;
using System.Diagnostics;

namespace Proyecto_Diseño.Controllers
{
    public class HomeController : Controller
    {
        public IActionResult Index()
        {
            return View();
        }

        public IActionResult Privacy()
        {
            return View();
        }

        public IActionResult Consultas(string? buscar)
        {
            NewFolder.Scons cons = new NewFolder.Scons();//la carpeta donde se encuentra la clase Scons, no se porque el c# no me deja ponerle el nombre a la carpeta  XD
            IEnumerable<Models.MCon> MC;

            if (!string.IsNullOrWhiteSpace(buscar))
            {
                MC = cons.Buscar(buscar);
            }
            else
            {
                MC = cons.Seleccionar();
            }

            return View("Consultas", MC);
        }

        public IActionResult NuevaConsulta()
        {
            return View();
        }

        [HttpPost]
        public IActionResult Crear(MCon mc)
        {
            NewFolder.Scons cons = new NewFolder.Scons();
            cons.Insertar(mc);
            return RedirectToAction("Consultas");
        }

        public IActionResult Expedientes()
        {
            return View();
        }

        [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
        public IActionResult Error()
        {
            return View(new ErrorViewModel { RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier });
        }
    }
}
