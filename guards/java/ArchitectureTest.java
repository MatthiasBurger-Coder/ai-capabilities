package example;

import com.tngtech.archunit.core.domain.JavaClasses;
import com.tngtech.archunit.core.importer.ClassFileImporter;
import com.tngtech.archunit.core.importer.ImportOption;
import org.junit.jupiter.api.Test;
import static com.tngtech.archunit.lang.syntax.ArchRuleDefinition.noClasses;

class ArchitectureTest {
    // Bind these package patterns and production classpath to the module.
    static final String ROOT = "example", DOMAIN = "..domain..",
        PORT = "..port..", APP = "..application..", ADAPTER = "..adapter..";
    final JavaClasses classes = new ClassFileImporter()
        .withImportOption(new ImportOption.DoNotIncludeTests())
        .importPackages(ROOT);

    @Test void domainPurity() {
        noClasses().that().resideInAPackage(DOMAIN).should().dependOnClassesThat()
            .resideInAnyPackage(PORT, APP, ADAPTER, "java.io..", "java.nio.file..", "java.net..")
            .as("ARCH-01").check(classes);
    }

    @Test void direction() {
        noClasses().that().resideInAnyPackage(APP, PORT).should().dependOnClassesThat()
            .resideInAPackage(ADAPTER).as("ARCH-02").check(classes);
    }

    @Test void libraries() {
        noClasses().that().resideOutsideOfPackage(ADAPTER).should().dependOnClassesThat()
            .resideOutsideOfPackages(ROOT + "..", "java..", "javax..")
            .as("DEP-02").check(classes);
    }

    @Test void output() {
        noClasses().should().accessField(System.class, "out").as("OBS-01").check(classes);
    }
}
