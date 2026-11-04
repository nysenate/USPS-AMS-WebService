package gov.nysenate.ams.client.response;

public record StatusResponse(boolean success, String apiVersion, Integer dataExpireDays) implements BaseResponse {
    public static StatusResponse unavailable() {
        return new StatusResponse(false, null, null);
    }
}
