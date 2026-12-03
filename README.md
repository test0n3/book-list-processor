# Script Book List Processor

Small script to clean the titles of a list made with:

```console
eza -1 >> books_list.txt
```

Input file is like:

```txt
'5.1 SEM Introduction to the RUP model.mp4'
"[IT] 3scale - The API Owner's Manual - Best practices of successful API teams.pdf"
'[IT] - 24 Patterns for Clean Code - Robert Beisert.azw3'
'[IT] - 24 Patterns for Clean Code - Robert Beisert.epub'
'[IT] - 24 Patterns for Clean Code - Robert Beisert.mobi'
'[IT] - 24 Patterns for Clean Code - Robert Beisert.pdf'
'[IT] - 100+ Java Programs with Output Useful collection of Java Programs - Aniket Pataskar.azw3'
'[IT] - 100+ Java Programs with Output Useful collection of Java Programs - Aniket Pataskar.epub'
'[IT] - 100+ Java Programs with Output Useful collection of Java Programs - Aniket Pataskar.mobi'
'[IT] - 100+ Java Programs with Output Useful collection of Java Programs - Aniket Pataskar.pdf'
'Visual Modeling with Rational Rose 2000 and UML.chm'
'Visual Modeling with Rational Rose 2002 and UML.chm'
'Wiley - Architecting Enterprise Solutions.chm'
'Wiley - Business Modeling With UML Business Patterns At Work.pdf'
'Wiley - Designing Security Architecture Solutionsps.pdf'
'Wiley - Modelling Complex Projects.pdf'
'Wiley - Software Factories Assembling Applications with Patterns Models Frameworks and Tools.chm'
'Wiley - The Art of Software Architecture.chm'
'Wiley - Refactoring Software, Architectures, and Projects in Crisis.pdf'
'[IT] GoRails - Ruby on Rails Crash Course Authentication and Authorization'
'[IT] - Acceso a datos con el lenguaje SQL'
'[IT] - Adventures in Web Animations'
'[IT] Alfaomega - El Gran Libro de Programacion Avanzada con Android'
'[IT] Alfaomega - Java 2'
'[IT] - Android - Guía de Desarrollo de Aplicaciones para Smartphones y Tabletas (2a edición)'
'[IT] - Android 4 - Principios del Desarrollo de Aplicaciones Java'
'[IT] - AppDev - Android Development Using Eclipse'
'[IT] - Arquitectura Java Sólida - Cecilio Álvarez Caules'
'[IT] Aula Mentor - Desarrollo de aplicaciones para Android II'
'writingeffectiveucs.pdf'
```

The result is like:

```txt
5.1 SEM Introduction to the RUP model
[IT] 3scale - The API Owner's Manual - Best practices of successful API teams
[IT] - 24 Patterns for Clean Code - Robert Beisert
[IT] - 100+ Java Programs with Output Useful collection of Java Programs - Aniket Pataskar
Visual Modeling with Rational Rose 2000 and UML
Visual Modeling with Rational Rose 2002 and UML
Wiley - Architecting Enterprise Solutions
Wiley - Business Modeling With UML Business Patterns At Work
Wiley - Designing Security Architecture Solutionsps
Wiley - Modelling Complex Projects
Wiley - Software Factories Assembling Applications with Patterns Models Frameworks and Tools
Wiley - The Art of Software Architecture
Wiley - Refactoring Software, Architectures, and Projects in Crisis
[IT] GoRails - Ruby on Rails Crash Course Authentication and Authorization
[IT] - Acceso a datos con el lenguaje SQL
[IT] - Adventures in Web Animations
[IT] Alfaomega - El Gran Libro de Programacion Avanzada con Android
[IT] Alfaomega - Java 2
[IT] - Android - Guía de Desarrollo de Aplicaciones para Smartphones y Tabletas (2a edición)
[IT] - Android 4 - Principios del Desarrollo de Aplicaciones Java
[IT] - AppDev - Android Development Using Eclipse
[IT] - Arquitectura Java Sólida - Cecilio Álvarez Caules
[IT] Aula Mentor - Desarrollo de aplicaciones para Android II
writingeffectiveucs
```

The purpose is to clean the **input text file** by removing file extensions and
duplicate titles. Include subdirectories in the list because they may contain
audiobook or video files for a book; do not filter directory entries out.

## Requirements

- Ruby 4.0.10

## Execution

```sh
ruby process_list <text_file.txt>
```

copilot --resume=85838174-196f-49d9-81de-0aec7eef5cae
