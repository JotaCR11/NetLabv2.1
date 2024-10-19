using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace NetLab.Controllers.RecepcionRomIns
{
    public class RecepcionRomInsController : Controller
    {
        // GET: RecepcionRomIns
        public ActionResult Index()
        {
            return View();
        }

        // GET: RecepcionRomIns/Details/5
        public ActionResult Details(int id)
        {
            return View();
        }

        // GET: RecepcionRomIns/Create
        public ActionResult Create()
        {
            return View();
        }

        // POST: RecepcionRomIns/Create
        [HttpPost]
        public ActionResult Create(FormCollection collection)
        {
            try
            {
                // TODO: Add insert logic here

                return RedirectToAction("Index");
            }
            catch
            {
                return View();
            }
        }

        // GET: RecepcionRomIns/Edit/5
        public ActionResult Edit(int id)
        {
            return View();
        }

        // POST: RecepcionRomIns/Edit/5
        [HttpPost]
        public ActionResult Edit(int id, FormCollection collection)
        {
            try
            {
                // TODO: Add update logic here

                return RedirectToAction("Index");
            }
            catch
            {
                return View();
            }
        }

        // GET: RecepcionRomIns/Delete/5
        public ActionResult Delete(int id)
        {
            return View();
        }

        // POST: RecepcionRomIns/Delete/5
        [HttpPost]
        public ActionResult Delete(int id, FormCollection collection)
        {
            try
            {
                // TODO: Add delete logic here

                return RedirectToAction("Index");
            }
            catch
            {
                return View();
            }
        }
    }
}
