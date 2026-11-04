package gov.nysenate.ams.controller;

import gov.nysenate.ams.client.response.BaseResponse;
import gov.nysenate.ams.client.response.CityStateResponse;
import gov.nysenate.ams.model.CityStateResult;

import jakarta.servlet.http.HttpServletRequest;
import tools.jackson.databind.JsonNode;

import java.util.regex.Pattern;

public class CityStateController extends BaseApiController<String> {
    private static final Pattern ZIP5 = Pattern.compile("\\d{5}");

    /* TODO - Implement init caps functionality for city/state */
    @Override
    protected String getInputFromParams(HttpServletRequest request) {
        return getZip5FromParams(request);
    }

    @Override
    protected String getInputFromJson(JsonNode node) {
        return node.asString();
    }

    @Override
    protected BaseResponse getResponse(String input) {
        // The AMS library takes the lookup key as a bare pointer with no length.
        if (!ZIP5.matcher(input).matches()) {
            return () -> false;
        }
        CityStateResult result = amsNativeProvider.cityStateLookup(input);
        return CityStateResponse.from(result);
    }
}
