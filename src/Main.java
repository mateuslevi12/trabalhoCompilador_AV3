import java.io.FileReader;
import java.io.IOException;
import java_cup.runtime.Symbol;

public class Main {
    public static void main(String[] args) {
        if (args.length < 1) {
            System.out.println("Uso: java Main <arquivo_de_entrada>");
            return;
        }

        String filename = args[0];

        try {
            FileReader fr = new FileReader(filename);
            Scanner scanner = new Scanner(fr);
            Parser parser = new Parser(scanner);

            System.out.println("Iniciando análise sintática...");
            Object result = parser.parse().value;

            System.out.println("\nArvore sintática gerada:");
            System.out.println(result);

        } catch (IOException e) {
            System.err.println("Erro ao ler arquivo: " + e.getMessage());
        } catch (Exception e) {
            System.err.println("Erro na análise: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
