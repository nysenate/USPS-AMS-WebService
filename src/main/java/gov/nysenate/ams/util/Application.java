package gov.nysenate.ams.util;

import gov.nysenate.ams.model.AmsSettings;
import gov.nysenate.ams.provider.AmsNativeProvider;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import org.slf4j.LoggerFactory;
import org.slf4j.Logger;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

@WebListener
public final class Application implements ServletContextListener {
    private static final Logger logger = LoggerFactory.getLogger(Application.class);

    private static final String DEFAULT_PROPERTY_FILENAME = "app.properties";

    public static final String CONTEXT_ATTRIBUTE = "ams";

    private Properties config;
    private AmsNativeProvider amsNativeProvider;
    private boolean opened;

    public Application() {}

    /** Throws if bootstrap fails, so the container refuses to start the webapp. */
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        if (!bootstrap()) {
            throw new IllegalStateException("AMS application bootstrap failed. See the log above for the cause.");
        }
        sce.getServletContext().setAttribute(CONTEXT_ATTRIBUTE, this);
        logger.info("AMS application bootstrap succeeded.");
    }

    /** The container calls this even after a failed start, when the AMS may be unloaded or unopened. */
    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        logger.info("Shutting down AMS application");
        if (opened && amsNativeProvider.shutDown()) {
            logger.info("Closed the AMS instance.");
        }
    }

    public boolean bootstrap() {
        try (InputStream in = Application.class.getClassLoader().getResourceAsStream(DEFAULT_PROPERTY_FILENAME)) {
            if (in == null) {
                logger.error("Could not find {} on the classpath!", DEFAULT_PROPERTY_FILENAME);
                return false;
            }
            this.config = new Properties();
            config.load(in);
        } catch (IOException e) {
            logger.error("Failed to pull in properties!", e);
            return false;
        }
        AmsSettings amsSettings = AmsSettings.fromConfig(config);
        if (!amsSettings.pathsSet()) {
            logger.error("Did not pull in all file paths from {}!", DEFAULT_PROPERTY_FILENAME);
            return false;
        }

        String libraryName = config.getProperty("shared.library.name", "amsnative").strip();
        this.amsNativeProvider = new AmsNativeProvider(libraryName, amsSettings);
        this.opened = amsNativeProvider.load();
        return opened;
    }

    public Properties getConfig() {
        return config;
    }

    public AmsNativeProvider getAmsNativeProvider() {
        return amsNativeProvider;
    }
}
