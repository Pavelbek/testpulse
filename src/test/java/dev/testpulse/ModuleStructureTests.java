package dev.testpulse;

import com.tngtech.archunit.core.importer.ImportOption;
import com.tngtech.archunit.junit.AnalyzeClasses;
import com.tngtech.archunit.junit.ArchTest;
import com.tngtech.archunit.lang.ArchRule;
import com.tngtech.archunit.lang.syntax.ArchRuleDefinition;
import org.junit.jupiter.api.Test;
import org.springframework.modulith.core.ApplicationModules;

@AnalyzeClasses(packages = "dev.testpulse", importOptions = ImportOption.DoNotIncludeTests.class)
class ModuleStructureTests {

    @Test
    void modulesHaveNoCyclesAndRespectBoundaries() {
        ApplicationModules.of(TestPulseApplication.class).verify();
    }

    @ArchTest
    static final ArchRule ingestionInternalsArePrivate = internalIsPrivateTo("ingestion");

    @ArchTest
    static final ArchRule analyticsInternalsArePrivate = internalIsPrivateTo("analytics");

    @ArchTest
    static final ArchRule aiInternalsArePrivate = internalIsPrivateTo("ai");

    @ArchTest
    static final ArchRule notificationsInternalsArePrivate = internalIsPrivateTo("notifications");

    private static ArchRule internalIsPrivateTo(String module) {
        return ArchRuleDefinition.noClasses()
                .that()
                .resideOutsideOfPackage("dev.testpulse." + module + "..")
                .should()
                .dependOnClassesThat()
                .resideInAPackage("dev.testpulse." + module + ".internal..")
                .because("modules may only use another module's api package");
    }
}
