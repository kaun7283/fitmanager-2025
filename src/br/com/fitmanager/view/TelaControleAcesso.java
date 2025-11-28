package br.com.fitmanager.view;

import br.com.fitmanager.dao.AlunoDAO;
import br.com.fitmanager.dao.RegistroPresencaDAO;
import br.com.fitmanager.exception.AlunoBloqueadoException;
import br.com.fitmanager.model.Aluno;
import javax.swing.*;
import java.awt.*;

public class TelaControleAcesso extends JFrame {
    private JTextField campoCpf = new JTextField(20);
    private AlunoDAO alunoDAO = new AlunoDAO();
    private RegistroPresencaDAO presencaDAO = new RegistroPresencaDAO();

    public TelaControleAcesso() {
        setTitle("FitManager - Controle de Acesso");
        setSize(500, 300);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setLocationRelativeTo(null);
        setLayout(new BorderLayout());

        JPanel p = new JPanel(new GridBagLayout());
        GridBagConstraints gbc = new GridBagConstraints();
        gbc.insets = new Insets(15, 15, 15, 15);

        JLabel titulo = new JLabel("DIGITE SEU CPF PARA ENTRAR");
        titulo.setFont(new Font("Arial", Font.BOLD, 20));
        gbc.gridx = 0; gbc.gridy = 0; gbc.gridwidth = 2;
        p.add(titulo, gbc);

        gbc.gridwidth = 1; gbc.gridy = 1;
        p.add(new JLabel("CPF:"), gbc);
        gbc.gridx = 1;
        p.add(campoCpf, gbc);

        JButton btn = new JButton("ENTRAR NA ACADEMIA");
        btn.setBackground(new Color(0, 150, 0));
        btn.setForeground(Color.WHITE);
        btn.setFont(new Font("Arial", Font.BOLD, 18));
        gbc.gridx = 0; gbc.gridy = 2; gbc.gridwidth = 2;
        gbc.fill = GridBagConstraints.HORIZONTAL;
        p.add(btn, gbc);

        btn.addActionListener(e -> registrar());

        add(p, BorderLayout.CENTER);
    }

    private void registrar() {
        String cpf = campoCpf.getText().trim();
        Aluno aluno = alunoDAO.buscarPorCpf(cpf);
        if (aluno == null) {
            JOptionPane.showMessageDialog(this, "Aluno não encontrado!", "Erro", 0);
            return;
        }
        try {
            presencaDAO.registrarEntrada(aluno.getId());
            JOptionPane.showMessageDialog(this, "Bem-vindo(a), " + aluno.getNome() + "!", "Liberado", 1);
            campoCpf.setText("");
        } catch (AlunoBloqueadoException ex) {
            JOptionPane.showMessageDialog(this, ex.getMessage(), "BLOQUEADO", 0);
        }
    }

    public static void main(String[] args) {
        new TelaControleAcesso().setVisible(true);
    }
}