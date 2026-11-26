package com.automation;
import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class TestRunner {
    @Test
    void testAll() {
        String tag = System.getProperty("tag");
        Runner.Builder runner = Runner.path("classpath:features");

        if (tag != null && !tag.isBlank()) {
            runner.tags(tag);
        }

        Results results = runner.parallel(1);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}