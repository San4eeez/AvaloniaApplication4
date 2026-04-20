using Avalonia;
using Avalonia.Controls;
using Avalonia.Markup.Xaml;
using AvaloniaApplication4.Context;
using AvaloniaApplication4.Models;
using Microsoft.EntityFrameworkCore;
using System;
using System.Linq;

namespace AvaloniaApplication4;

public partial class Window1 : Window
{
    public Window1()
    {
        InitializeComponent();
        GetInfo();

        if (SaveUser._user.Idrole == 2)
        {
            SearchBox.IsVisible = false;
            SortBox.IsVisible = false;
            AddProd.IsVisible = false;
        }
    }

    public void GetInfo()
    {
        PostgresContext context = new PostgresContext();

        var listProduct = context.Products.Include(x => x.Idorders).ToList();

        if (SearchBox.Text != null)
        {
            listProduct = listProduct.Where(x => x.Nameproduct.ToLower().Contains(SearchBox.Text.ToLower())).ToList();
        }

        switch (SortBox.SelectedIndex)
        {
            case 0:
                listProduct = listProduct.OrderBy(x => x.Cost).ToList();
                break;
            case 1:
                listProduct = listProduct.OrderByDescending(x => x.Cost).ToList();
                break;
        }

        ListProduct.ItemsSource = listProduct;
    }

    private void SearchBox_KeyUp(object? sender, Avalonia.Input.KeyEventArgs e)
    {
        GetInfo();
    }

    private void SortBox_SelectionChanged(object? sender, SelectionChangedEventArgs e)
    {
        GetInfo();
    }

    private void Button_Click(object? sender, Avalonia.Interactivity.RoutedEventArgs e)
    {
        AddProductr addProductr = new AddProductr();
        addProductr.Show();
        this.Close();
    }

    private void Button_Click_1(object? sender, Avalonia.Interactivity.RoutedEventArgs e)
    {
        MainWindow main = new MainWindow();
        main.Show();
        this.Close();

    }

    private void Button_Click_2(object? sender, Avalonia.Interactivity.RoutedEventArgs e)
    {
        int id = (int)(sender as Button)!.Tag!;

        PostgresContext postgresContext = new PostgresContext();

        var product = postgresContext.Products.Include(x => x.Idorders).FirstOrDefault(x => x.Idproduct == id);

        if (product != null && product.Idorders.Count == 0)
        {
            postgresContext.Products.Remove(product);
            postgresContext.SaveChanges();

            GetInfo();
        }

    }

    private void ListProduct_SelectionChanged(object? sender, SelectionChangedEventArgs e)
    {
        var product = ListProduct.SelectedItem as Product;

        AddProductr addProductr = new AddProductr(product);
        addProductr.Show();
        this.Close();
    }
}