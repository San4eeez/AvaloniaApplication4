using Avalonia.Controls;
using AvaloniaApplication4.Context;
using System.Linq;

namespace AvaloniaApplication4
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
        }

        private void Button_Click(object? sender, Avalonia.Interactivity.RoutedEventArgs e)
        {
            PostgresContext context = new PostgresContext();

            if (LoginBox.Text != null && PasswordBox.Text != null)
            {
                var user = context.Users.FirstOrDefault(x => x.Password == PasswordBox.Text && x.Login == LoginBox.Text);

                if (user != null)
                {
                    SaveUser._user = user;
                    Window1 window = new Window1();
                    window.Show();
                    this.Close();
                }
            }
        }
    }
}