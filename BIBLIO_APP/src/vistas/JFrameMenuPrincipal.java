package vistas;

import javax.swing.*;
import java.awt.*;
import java.awt.event.*;
import utilidades.Sesion;

public class JFrameMenuPrincipal extends JFrame {

    private JButton btnCerrarSesion;
    private JButton btnClientes;
    private JButton btnInventario;
    private JButton btnProveedores;
    private JButton btnVehiculos;
    private JButton btnVentas;
    private JLabel MensajePantalla;

    public JFrameMenuPrincipal() {
        initComponents();
        this.setSize(700, 400);
        this.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        this.setLocationRelativeTo(null);
        setTitle("Menu principal - Bienvenido, " + Sesion.usuarioActual);
    }

    private void initComponents() {
        MensajePantalla = new JLabel();
        btnClientes = new JButton();
        btnProveedores = new JButton();
        btnVehiculos = new JButton();
        btnInventario = new JButton();
        btnVentas = new JButton();
        btnCerrarSesion = new JButton();

        setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE);

        MensajePantalla.setFont(new Font("Segoe UI", 1, 18));
        MensajePantalla.setHorizontalAlignment(SwingConstants.CENTER);
        MensajePantalla.setText("Tienda de Vehículos Shidalgra");

        // btnClientes.setText("Clientes");
        // btnClientes.addActionListener(new ActionListener() {
        //     public void actionPerformed(ActionEvent evt) {
        //         btnClientesActionPerformed(evt);
        //     }
        // });

        // btnProveedores.setText("Proveedores");
        // btnProveedores.addActionListener(new ActionListener() {
        //     public void actionPerformed(ActionEvent evt) {
        //         btnProveedoresActionPerformed(evt);
        //     }
        // });

        btnVehiculos.setText("Vehículos");

        btnInventario.setText("Inventario");

        btnVentas.setText("Ventas");

        btnCerrarSesion.setText("Cerrar sesión");
        btnCerrarSesion.addActionListener(new ActionListener() {
            public void actionPerformed(ActionEvent evt) {
                btnCerrarSesionPerformed(evt);
            }
        });

        GroupLayout layout = new GroupLayout(getContentPane());
        getContentPane().setLayout(layout);
        layout.setHorizontalGroup(
                layout.createParallelGroup(GroupLayout.Alignment.CENTER)
                        .addComponent(MensajePantalla, 0, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                        .addComponent(btnClientes, 0, GroupLayout.DEFAULT_SIZE,
                                160)
                        .addComponent(btnProveedores, 0, GroupLayout.DEFAULT_SIZE,
                                160)
                        .addComponent(btnVehiculos, 0, GroupLayout.DEFAULT_SIZE,
                                160)
                        .addComponent(btnInventario, 0, GroupLayout.DEFAULT_SIZE,
                                160)
                        .addComponent(btnVentas, 0, GroupLayout.DEFAULT_SIZE,
                                160)
                        .addComponent(btnCerrarSesion, 0, GroupLayout.DEFAULT_SIZE,
                                160));

        layout.setVerticalGroup(
                layout.createParallelGroup(GroupLayout.Alignment.LEADING)
                        .addGroup(layout.createSequentialGroup()
                                .addGap(25)
                                .addComponent(MensajePantalla)
                                .addGap(26)
                                .addComponent(btnClientes)
                                .addGap(18)
                                .addComponent(btnProveedores)
                                .addGap(18)
                                .addComponent(btnVehiculos)
                                .addGap(18)
                                .addComponent(btnInventario)
                                .addGap(18)
                                .addComponent(btnVentas)
                                .addGap(18)
                                .addComponent(btnCerrarSesion)
                                .addContainerGap(37, Short.MAX_VALUE)));

        pack();

    }

    private void btnCerrarSesionPerformed(ActionEvent evt) {
        Object[] Opciones = { "Sí", "No" };
        int respuesta = JOptionPane.showOptionDialog(this, "¿Desea cerrar sesión?", "Corfirmar salir",
                JOptionPane.YES_NO_OPTION, JOptionPane.QUESTION_MESSAGE, null, Opciones, Opciones[1]);
        if (respuesta == JOptionPane.YES_OPTION) {
            this.dispose();
            new JFrameLogin().setVisible(true);
        }
    }

    // private void btnClientesActionPerformed(ActionEvent evt) {

    //     new JFrameClientes().setVisible(true);
    //     this.dispose();
    // }

    // private void btnProveedoresActionPerformed(ActionEvent evt) {

    //     new JFrameProveedores().setVisible(true);
    //     this.dispose();
    // }

    public static void main(String args[]) {
        EventQueue.invokeLater(new Runnable() {
            public void run() {
                new JFrameMenuPrincipal().setVisible(true);
            }
        });
    }
}