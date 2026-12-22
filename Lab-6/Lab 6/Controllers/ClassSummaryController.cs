using Microsoft.AspNetCore.Mvc;

namespace Lab_6.Controllers
{
    public class ClassSummaryController : Controller
    {
        public IActionResult ShowChart()
        {
            return View();
        }

        [HttpPost]
        public List<object> GetClassSummary()
        {
            // Sample data for demonstration
            List<object> data = new List<object>();

            List<string> labels = new List<string> 
            { 
                "Computer Science", 
                "Information Technology", 
                "Software Engineering" 
            };
            data.Add(labels);

            List<int> studentCount = new List<int> { 30, 25, 20 };
            data.Add(studentCount);

            return data;
        }
    }
}
