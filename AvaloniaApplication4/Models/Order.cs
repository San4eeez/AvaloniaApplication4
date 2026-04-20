using System;
using System.Collections.Generic;

namespace AvaloniaApplication4.Models;

public partial class Order
{
    public int Idorder { get; set; }

    public int? Iduser { get; set; }

    public virtual ICollection<Product> Idproducts { get; set; } = new List<Product>();
}
