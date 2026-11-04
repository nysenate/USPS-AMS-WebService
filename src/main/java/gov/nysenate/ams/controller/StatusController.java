package gov.nysenate.ams.controller;

import gov.nysenate.ams.client.response.StatusResponse;
import gov.nysenate.ams.filter.ApiFilter;
import gov.nysenate.ams.provider.AmsNativeProvider;
import gov.nysenate.ams.util.Application;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Reports the AMS library version and how many days remain before its data expires.
 */
public class StatusController extends HttpServlet {
    private AmsNativeProvider amsNativeProvider;

    @Override
    public void init(ServletConfig config) {
        Application app = (Application) config.getServletContext().getAttribute(Application.CONTEXT_ATTRIBUTE);
        this.amsNativeProvider = app.getAmsNativeProvider();
    }

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) {
        StatusResponse status = new StatusResponse(amsNativeProvider.getApiVersion(),
                amsNativeProvider.getDataExpireDays());
        ApiFilter.setApiResponse(status, request);
    }
}
