using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication3.Models
{
    public class Student
    {
        public int StudentID { get; set; }

        public string Name { get; set; }

        public string Email { get; set; }

        public string Course { get; set; }

        public Student()
        {
        }

        public Student(int id, string name, string email, string course)
        {
            StudentID = id;
            Name = name;
            Email = email;
            Course = course;
        }
    }
}