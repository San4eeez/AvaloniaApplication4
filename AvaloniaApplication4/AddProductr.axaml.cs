using Avalonia;
using Avalonia.Controls;
using Avalonia.Markup.Xaml;
using AvaloniaApplication4.Context;
using AvaloniaApplication4.Models;
using Microsoft.EntityFrameworkCore;
using System;
using System.Linq;

namespace AvaloniaApplication4;

public partial class AddProductr : Window
{
    public AddProductr()
    {
        InitializeComponent();
        DataContext = new Product();

    }

    public AddProductr(Product product)
    {
        InitializeComponent();
        DataContext = product;

    }

    private void Button_Click(object? sender, Avalonia.Interactivity.RoutedEventArgs e)
    {
        try
        {
            PostgresContext postgresContext = new PostgresContext();

            var product = DataContext as Product;

            postgresContext.Products.Add(product);

            postgresContext.SaveChanges();

            Window1 window = new Window1();
            window.Show();
            this.Close();
        }
        catch
        {

        }
    }

    private void Button_Click_1(object? sender, Avalonia.Interactivity.RoutedEventArgs e)
    {
        try
        {
            PostgresContext postgresContext = new PostgresContext();

            var product = DataContext as Product;

            var redactionProduct = postgresContext.Products.Include(x => x.Idorders).FirstOrDefault(x => x.Idproduct == product.Idproduct);


            redactionProduct.Nameproduct = product.Nameproduct;

            postgresContext.Products.Update(redactionProduct);

            postgresContext.SaveChanges();

            Window1 window = new Window1();
            window.Show();
            this.Close();
        }
        catch (Exception ex)
        {

        }
    }
}