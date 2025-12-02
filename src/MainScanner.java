import java.io.FileReader;
import java.io.IOException;
import java_cup.runtime.Symbol;

public class MainScanner {
    public static void main(String[] args) {
        if (args.length < 1) {
            System.out.println("Uso: java MainScanner <arquivo_de_entrada>");
            return;
        }

        System.out.println("=== DEBUG DO SCANNER ===");
        System.out.println("Lendo arquivo: " + args[0]);
        System.out.println("-------------------------");

        try {
            FileReader fr = new FileReader(args[0]);
            Scanner scanner = new Scanner(fr);
            Symbol token;

            while (true) {
                token = scanner.next_token();

                // Imprime o token lido
                System.out.printf("Token: %-15s Valor: %-10s Linha: %d Coluna: %d%n",
                        sym.terminalNames[token.sym],
                        token.value,
                        token.left,
                        token.right);

                if (token.sym == sym.EOF) {
                    System.out.println("=== FIM DOS TOKENS ===");
                    break;
                }
            }

        } catch (IOException e) {
            System.err.println("Erro ao ler arquivo: " + e.getMessage());
        } catch (Exception e) {
            System.err.println("Erro inesperado:");
            e.printStackTrace();
        }
    }
}
