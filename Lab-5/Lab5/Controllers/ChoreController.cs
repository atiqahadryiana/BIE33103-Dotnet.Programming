using Lab5.Models;
using Microsoft.AspNetCore.Mvc;

namespace Lab5.Controllers
{
    public class ChoreController : Controller
    {
        public IActionResult List()
        {
            var chores = new List<Chore>
            {
                new Chore
                {
                    Id = 1,
                    Title = "Complete lab assignment",
                    Description = "Finish the lab assignment for Web Core MVC",
                    DueDate = DateTime.Now.AddDays(7),
                    Status = "ongoing"
                },
                new Chore
                {
                    Id = 2,
                    Title = "Study for exam",
                    Description = "Prepare for upcoming exam on MVC concepts",
                    DueDate = DateTime.Now.AddDays(14),
                    Status = "ongoing"
                }
            };

            return View(chores);
        }
    }
}
