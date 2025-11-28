package br.com.fitmanager.dao;

import br.com.fitmanager.model.Aluno;
import br.com.fitmanager.util.Conexao;
import java.sql.*;
import java.time.LocalDate;

public class AlunoDAO {
    public Aluno buscarPorCpf(String cpf) {
        String sql = "SELECT * FROM aluno WHERE REPLACE(REPLACE(cpf, '.', ''), '-', '') = ?";
        try (Connection c = Conexao.conectar(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, cpf.replaceAll("\\D", ""));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Aluno a = new Aluno();
                a.setId(rs.getInt("id"));
                a.setNome(rs.getString("nome"));
                a.setCpf(rs.getString("cpf"));
                a.setTelefone(rs.getString("telefone"));
                if (rs.getDate("data_nascimento") != null)
                    a.setDataNascimento(rs.getDate("data_nascimento").toLocalDate());
                return a;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
}