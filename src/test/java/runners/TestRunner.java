package runners;

import io.cucumber.testng.CucumberOptions;
import library.engine.api.runner.AutoEngBaseTestAPI;

@CucumberOptions(tags = {"@TestRun", "not @ignore"})
public class TestRunner extends AutoEngBaseTestAPI {
}