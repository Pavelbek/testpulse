package dev.testpulse;

import org.junit.jupiter.api.Test;
import org.springframework.modulith.core.ApplicationModules;

class ModuleStructureTests {

    // Fails on cyclic dependencies and on access to another module's internal package.
    @Test
    void modulesHaveNoCyclesAndRespectBoundaries() {
        ApplicationModules.of(TestPulseApplication.class).verify();
    }
}
