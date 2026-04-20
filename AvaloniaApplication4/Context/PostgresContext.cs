using System;
using System.Collections.Generic;
using AvaloniaApplication4.Models;
using Microsoft.EntityFrameworkCore;

namespace AvaloniaApplication4.Context;

public partial class PostgresContext : DbContext
{
    public PostgresContext()
    {
    }

    public PostgresContext(DbContextOptions<PostgresContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Order> Orders { get; set; }

    public virtual DbSet<Product> Products { get; set; }

    public virtual DbSet<Role> Roles { get; set; }

    public virtual DbSet<User> Users { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
#warning To protect potentially sensitive information in your connection string, you should move it out of source code. You can avoid scaffolding the connection string by using the Name= syntax to read it from configuration - see https://go.microsoft.com/fwlink/?linkid=2131148. For more guidance on storing connection strings, see https://go.microsoft.com/fwlink/?LinkId=723263.
        => optionsBuilder.UseNpgsql("Host=localhost; Database=postgres; Username=postgres; Password=admin");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Order>(entity =>
        {
            entity.HasKey(e => e.Idorder).HasName("orders_pk");

            entity.ToTable("orders");

            entity.Property(e => e.Idorder).HasColumnName("idorder");
            entity.Property(e => e.Iduser).HasColumnName("iduser");

            entity.HasMany(d => d.Idproducts).WithMany(p => p.Idorders)
                .UsingEntity<Dictionary<string, object>>(
                    "ProductOrder",
                    r => r.HasOne<Product>().WithMany()
                        .HasForeignKey("Idproduct")
                        .OnDelete(DeleteBehavior.ClientSetNull)
                        .HasConstraintName("product_orders_product_fk"),
                    l => l.HasOne<Order>().WithMany()
                        .HasForeignKey("Idorder")
                        .OnDelete(DeleteBehavior.ClientSetNull)
                        .HasConstraintName("product_orders_orders_fk"),
                    j =>
                    {
                        j.HasKey("Idorder", "Idproduct").HasName("product_orders_pk");
                        j.ToTable("product_orders");
                        j.IndexerProperty<int>("Idorder").HasColumnName("idorder");
                        j.IndexerProperty<int>("Idproduct").HasColumnName("idproduct");
                    });
        });

        modelBuilder.Entity<Product>(entity =>
        {
            entity.HasKey(e => e.Idproduct).HasName("product_pk");

            entity.ToTable("product");

            entity.Property(e => e.Idproduct).HasColumnName("idproduct");
            entity.Property(e => e.Imagepath).HasColumnName("imagepath");
            entity.Property(e => e.Nameproduct).HasColumnName("nameproduct");
        });

        modelBuilder.Entity<Role>(entity =>
        {
            entity.HasKey(e => e.Idrole).HasName("roles_pk");

            entity.ToTable("roles");

            entity.Property(e => e.Idrole).HasColumnName("idrole");
            entity.Property(e => e.Namerole).HasColumnName("namerole");
        });

        modelBuilder.Entity<User>(entity =>
        {
            entity.HasKey(e => e.Iduser).HasName("user_pk");

            entity.ToTable("User");

            entity.Property(e => e.Iduser).HasColumnName("iduser");
            entity.Property(e => e.Idrole).HasColumnName("idrole");
            entity.Property(e => e.Login).HasColumnName("login");

            entity.HasOne(d => d.IdroleNavigation).WithMany(p => p.Users)
                .HasForeignKey(d => d.Idrole)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("user_roles_fk");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
