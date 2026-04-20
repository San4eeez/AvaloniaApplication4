using Avalonia.Media.Imaging;
using System;
using System.Collections.Generic;

namespace AvaloniaApplication4.Models;

public partial class Product
{
    public int Idproduct { get; set; }

    public string? Nameproduct { get; set; }

    public decimal Cost { get; set; }

    public string? Imagepath { get; set; }

    public Bitmap GetImage
    {
        get
        {
            if(Imagepath != null)
            {
                return new Bitmap(AppDomain.CurrentDomain.BaseDirectory + "/Images/" + Imagepath);
            }
            else
            {
                return new Bitmap(AppDomain.CurrentDomain.BaseDirectory + "/Images/picture.png");
            }
        }
    }

    public virtual ICollection<Order> Idorders { get; set; } = new List<Order>();
}
