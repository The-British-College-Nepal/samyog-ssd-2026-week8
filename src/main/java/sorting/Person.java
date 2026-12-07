package sorting;

/**
 * Person class representing height, age, and gender.
 *
 * @author mdixon (adapted for SSD 2026 by Sudan Pudasaini)
 */
public class Person {

    private int height;
    private int age;
    private boolean isMale;

    public Person(int height, int age, boolean isMale) {
        this.height = height;
        this.age = age;
        this.isMale = isMale;
    }

    public int getHeight() {
        return height;
    }

    public void setHeight(int height) {
        this.height = height;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public boolean isMale() {
        return isMale;
    }

    public void setMale(boolean isMale) {
        this.isMale = isMale;
    }

    @Override
    public String toString() {
        return "Height: " + height + "cm, age: " + age + " years, " + (isMale ? "male" : "female");
    }
}
