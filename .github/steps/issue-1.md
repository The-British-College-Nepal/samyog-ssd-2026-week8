### 🎯 Objective
Implement the core collection and counting methods in [`Census.java`](src/main/java/sorting/Census.java).

---

### 📋 Acceptance Criteria
1. **`addPerson(Person person)`** — adds `person` to `people` (ignore `null`).
2. **`removePerson(Person person)`** — removes `person` from `people` and returns `boolean`.
3. **`countPeople()`** — returns `people.size()`.
4. **`countMales()`** — counts all `Person` objects where `person.isMale()` is `true`.
5. **`countFemales()`** — returns `countPeople() - countMales()`.

---

### 🌿 Your GitHub Issue Workflow
1. Create a feature branch:
   ```bash
   git checkout -b fix/issue-1-census-counts
   ```
2. Implement the TODOs in `Census.java` and verify locally:
   ```bash
   mvn test -Dtest=Step1CensusCountingTest
   ```
3. Commit, push, and merge via Pull Request into `main` (`Closes #1`) to unlock **Task 2**!
