package gov.nysenate.ams.controller;

import gov.nysenate.ams.client.response.StatusResponse;
import gov.nysenate.ams.filter.ApiFilter;
import gov.nysenate.ams.provider.AmsNativeProvider;
import gov.nysenate.ams.util.Application;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Reports the AMS library version and how many days remain before its data expires.
 */
public class StatusController extends HttpServlet {
    private AmsNativeProvider amsNativeProvider;
    private boolean initialized;

    @Override
    public void init(ServletConfig config) {
        ServletContext context = config.getServletContext();
        Application app = (Application) context.getAttribute(Application.CONTEXT_ATTRIBUTE);
        this.amsNativeProvider = app.getAmsNativeProvider();
        // The native methods throw if bootstrap failed before the library was loaded.
        this.initialized = Boolean.TRUE.equals(context.getAttribute("init"));
    }

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) {
        StatusResponse status = initialized
                ? new StatusResponse(true, amsNativeProvider.getApiVersion(), amsNativeProvider.getDataExpireDays())
                : StatusResponse.unavailable();
        ApiFilter.setApiResponse(status, request);
    }
}
