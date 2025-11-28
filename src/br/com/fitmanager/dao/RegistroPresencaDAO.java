package br.com.fitmanager.dao;

import br.com.fitmanager.exception.AlunoBloqueadoException;
import br.com.fitmanager.util.Conexao;
import java.sql.*;

public class RegistroPresencaDAO {
    public void registrarEntrada(int alunoId) throws AlunoBloqueadoException {
        String sql = "INSERT INTO registro_presenca (aluno_id) VALUES (?)";
        String check = "SELECT status FROM matricula WHERE aluno_id = ? AND status = 'ATIVA'";

        try (Connection c = Conexao.conectar()) {
            PreparedStatement ps = c.prepareStatement(check);
            ps.setInt(1, alunoId);
            if (!ps.executeQuery().next()) {
                throw new AlunoBloqueadoException("ACESSO BLOQUEADO!\nMatrícula vencida ou inexistente.");
            }
            PreparedStatement ps2 = c.prepareStatement(sql);
            ps2.setInt(1, alunoId);
            ps2.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
}