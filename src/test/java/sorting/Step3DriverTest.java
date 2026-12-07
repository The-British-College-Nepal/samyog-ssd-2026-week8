package sorting;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.ByteArrayOutputStream;
import java.io.PrintStream;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Issue #3: Driver Integration & End-to-End Verification")
public class Step3DriverTest {

    @Test
    @DisplayName("Driver.main executes all Census sorts without error")
    void testDriverExecution() {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        PrintStream originalOut = System.out;
        try {
            System.setOut(new PrintStream(out));
            assertDoesNotThrow(() -> Driver.main(new String[]{}));
        } finally {
            System.setOut(originalOut);
        }

        String output = out.toString();
        assertTrue(output.contains("People in census"));
        assertTrue(output.contains("Height: 150cm, age: 20 years, female"));
        assertTrue(output.contains("Height: 190cm, age: 90 years, male"));
    }
}
