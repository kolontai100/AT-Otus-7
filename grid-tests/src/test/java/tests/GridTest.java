package tests;

import java.net.URI;
import java.time.Duration;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.firefox.FirefoxOptions;
import org.openqa.selenium.remote.RemoteWebDriver;

public class GridTest {

    private static final String HUB_URL = "http://localhost:4444/wd/hub";

    private WebDriver driver;

    @BeforeEach
    public void setUp() throws Exception {
        String baseUrl = System.getProperty("baseUrl");
        String browser = System.getProperty("browser");
        String browserVersion = System.getProperty("browserVersion");

        if (baseUrl == null || browser == null || browserVersion == null) {
            Assertions.fail("Задайте свойства -DbaseUrl, -Dbrowser, -DbrowserVersion");
        }

        driver = createDriver(browser, browserVersion);
        driver.manage().timeouts().implicitlyWait(Duration.ofSeconds(5));
    }

    private WebDriver createDriver(String browser, String browserVersion) throws Exception {
        if (browser.equalsIgnoreCase("chrome")) {
            ChromeOptions options = new ChromeOptions();
            options.setBrowserVersion(browserVersion);
            return new RemoteWebDriver(URI.create(HUB_URL).toURL(), options);
        }

        if (browser.equalsIgnoreCase("firefox")) {
            FirefoxOptions options = new FirefoxOptions();
            options.setBrowserVersion(browserVersion);
            return new RemoteWebDriver(URI.create(HUB_URL).toURL(), options);
        }

        Assertions.fail("Неизвестный браузер: " + browser);
        return null;
    }

    @AfterEach
    public void tearDown() {
        if (driver != null) {
            driver.quit();
        }
    }

    @Test
    public void pageOpensOnGrid() {
        String baseUrl = System.getProperty("baseUrl");

        driver.get(baseUrl);

        String title = driver.getTitle();
        Assertions.assertFalse(title.isEmpty(), "Заголовок страницы пустой");
    }
}