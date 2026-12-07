### 🎯 Objective
Implement custom sorting in [`Census.java`](src/main/java/sorting/Census.java) using `Comparator` / lambdas, AND **resolve a real Git merge conflict** in [`TEAM_NOTES.md`](TEAM_NOTES.md).

---

### 📋 Part A: Java Sorting (`Census.java`)
1. **`sortOnAge()`** — sort `people` ascending by `getAge()` using `Collections.sort` or `people.sort(...)`.
2. **`sortOnHeight()`** — sort `people` ascending by `getHeight()` using a lambda expression `(p1, p2) -> Integer.compare(p1.getHeight(), p2.getHeight())`.
3. **`sortOnGender()`** — sort `people` using `Boolean.compare(p1.isMale(), p2.isMale())`.

---

### ⚔️ Part B: Resolving a Merge Conflict (`TEAM_NOTES.md`)
Your teammate pushed complexity notes to the branch `origin/teammate/census-notes`, editing the same line in `TEAM_NOTES.md`!
1. Sync `main` and create your feature branch:
   ```bash
   git checkout main
   git pull origin main
   git checkout -b fix/issue-2-sorting-and-conflict
   ```
2. Edit line 4 of `TEAM_NOTES.md` to say:
   `Status: Implemented age, height, and gender comparators.`
   Then commit your change:
   ```bash
   git add TEAM_NOTES.md
   git commit -m "docs: update census status in TEAM_NOTES.md"
   ```
3. Now fetch and merge your teammate's branch:
   ```bash
   git fetch origin
   git merge origin/teammate/census-notes
   ```
   **BOOM — `CONFLICT (content): Merge conflict in TEAM_NOTES.md`!**
4. Open `TEAM_NOTES.md` in your IDE. Remove the `<<<<<<<`, `=======`, `>>>>>>>` markers and **keep BOTH lines** (your status AND your teammate's `O(n log n) Timsort` note!).
5. Stage and finish the merge commit:
   ```bash
   git add TEAM_NOTES.md
   git commit -m "merge: resolve TEAM_NOTES conflict keeping both notes"
   ```
6. Verify locally (`mvn test -Dtest=Step1CensusCountingTest,Step2SortingAndConflictTest`), push, and merge into `main` (`Closes #2`)!
