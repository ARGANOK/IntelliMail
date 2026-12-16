package com.intellimail;

import org.junit.jupiter.api.Test;
import org.springframework.modulith.core.ApplicationModules;

import static org.junit.jupiter.api.Assertions.assertEquals;

class ModularityTests {

    @Test
    void discoversNineApplicationModules() {
        var modules = ApplicationModules.of(IntellimailBackendApplication.class);

        assertEquals(9, modules.stream().count(),
                "Expected nine IntelliMail application modules");
    }

    @Test
    void verifiesModularStructure() {
        ApplicationModules.of(IntellimailBackendApplication.class)
                .verify();
    }
}