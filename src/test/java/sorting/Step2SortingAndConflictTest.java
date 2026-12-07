package sorting;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Issue #2: Census Comparator Sorting & Merge Conflict Resolution Tests")
public class Step2SortingAndConflictTest {

    @Test
    @DisplayName("sortOnAge sorts people in ascending order of age")
    void testSortOnAge() {
        Census c = new Census();
        c.addPerson(new Person(170, 40, true));
        c.addPerson(new Person(150, 20, false));
        c.addPerson(new Person(190, 90, true));

        c.sortOnAge();
        List<Person> people = c.getPeople();
        assertEquals(20, people.get(0).getAge());
        assertEquals(40, people.get(1).getAge());
        assertEquals(90, people.get(2).getAge());
    }

    @Test
    @DisplayName("sortOnHeight sorts people in ascending order of height")
    void testSortOnHeight() {
        Census c = new Census();
        c.addPerson(new Person(170, 40, true));
        c.addPerson(new Person(150, 20, false));
        c.addPerson(new Person(190, 90, true));

        c.sortOnHeight();
        List<Person> people = c.getPeople();
        assertEquals(150, people.get(0).getHeight());
        assertEquals(170, people.get(1).getHeight());
        assertEquals(190, people.get(2).getHeight());
    }

    @Test
    @DisplayName("sortOnGender groups females (false) before males (true)")
    void testSortOnGender() {
        Census c = new Census();
        c.addPerson(new Person(170, 40, true));
        c.addPerson(new Person(150, 20, false));
        c.addPerson(new Person(190, 90, true));

        c.sortOnGender();
        List<Person> people = c.getPeople();
        assertFalse(people.get(0).isMale());
        assertTrue(people.get(1).isMale());
        assertTrue(people.get(2).isMale());
    }

    @Test
    @DisplayName("TEAM_NOTES.md has cleanly resolved merge conflict with no leftover markers")
    void testMergeConflictResolved() throws IOException {
        File notes = new File("TEAM_NOTES.md");
        assertTrue(notes.exists());
        String content = Files.readString(notes.toPath());

        assertFalse(content.contains("<<<<<<<"), "Leftover '<<<<<<<' conflict marker found in TEAM_NOTES.md");
        assertFalse(content.contains("======="), "Leftover '=======' conflict marker found in TEAM_NOTES.md");
        assertFalse(content.contains(">>>>>>>"), "Leftover '>>>>>>>' conflict marker found in TEAM_NOTES.md");
        assertTrue(content.contains("Timsort") || content.contains("O(n log n)"),
                "TEAM_NOTES.md must retain teammate's complexity note after merging origin/teammate/census-notes");
    }
}
