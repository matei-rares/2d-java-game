## Game made in 2022
Un joc 2D creat de la zero in Java, folosind o librarie pentru desen pe canvas. Proiectul a oferit experienta practica in procesarea imaginilor, manipularea pixelilor si gestionarea starilor unui joc, permitand intelegerea aprofundata a mecanicilor grafice si logice din dezvoltarea unui joc.

## Pornire si oprire

Este necesar un JDK (Java si javac) si driverul
[SQLite JDBC 3.8.11.2](https://repo.maven.apache.org/maven2/org/xerial/sqlite-jdbc/3.8.11.2/sqlite-jdbc-3.8.11.2.jar).
Descarca driverul in `lib/sqlite-jdbc-3.8.11.2.jar` sau seteaza variabila
`SQLITE_JDBC_JAR` la calea fisierului JAR. Pe Linux este necesara si o sesiune grafica.

- Windows: ruleaza `start.bat`; pentru oprire, inchide fereastra jocului sau ruleaza `stop.bat`.
- Linux: ruleaza `./start.sh`; pentru oprire, inchide fereastra jocului, apasa Ctrl+C in terminal sau ruleaza `./stop.sh` din alt terminal.

Scripturile de oprire afecteaza doar jocurile pornite de scriptul de start
corespunzator, din acelasi director. Nu te baza pe inchiderea terminalului pentru
a opri jocul: comportamentul depinde de sistem si de terminal.
