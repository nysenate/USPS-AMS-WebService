package gov.nysenate.ams.model;

import org.apache.commons.lang3.StringUtils;

import java.util.Properties;

public record AmsSettings(String systemPath, String address1Path, String addrIndexPath, String cityStatePath,
                          String crossRefPath, String elotPath, String elotIndexPath, String lacsLinkPath,
                          String dpvPath, String fnsPath, String suiteLinkPath, String abrstPath,
                          boolean elotEnabled, boolean ewsEnabled, boolean suiteLinkEnabled,
                          boolean abrstEnabled, boolean systemEnabled) {

    public static AmsSettings fromConfig(Properties config) {
        String systemPath = get(config, "ams.cfg.system.path");
        String address1Path = get(config, "ams.cfg.address1.path");
        String addrIndexPath = get(config, "ams.cfg.addrIndex.path");
        String cityStatePath = get(config, "ams.cfg.cityState.path");
        String crossRefPath = get(config, "ams.cfg.crossRef.path");
        String elotPath = get(config, "ams.cfg.elot.path");
        String elotIndexPath = get(config, "ams.cfg.elotIndex.path");
        String lacsLinkPath = get(config, "ams.cfg.lacsLink.path");
        String dpvPath = get(config, "ams.cfg.dpv.path");
        String fnsPath = get(config, "ams.cfg.fns.path");
        String suiteLinkPath = get(config, "ams.cfg.suiteLink.path");
        String abrstPath = get(config, "ams.cfg.abrst.path");

        boolean elotEnabled = getFlag(config, "ams.cfg.elot.enabled");
        boolean ewsEnabled = getFlag(config, "ams.cfg.ews.enabled");
        boolean suiteLinkEnabled = getFlag(config, "ams.cfg.suiteLink.enabled");
        boolean abrstEnabled = getFlag(config, "ams.cfg.abrst.enabled");
        boolean systemEnabled = getFlag(config, "ams.cfg.system.enabled");
        return new AmsSettings(systemPath, address1Path, addrIndexPath, cityStatePath, crossRefPath, elotPath,
                elotIndexPath, lacsLinkPath, dpvPath, fnsPath, suiteLinkPath, abrstPath,
                elotEnabled, ewsEnabled, suiteLinkEnabled, abrstEnabled, systemEnabled);
    }

    /** Properties keeps trailing whitespace in values, which would corrupt a data path. */
    private static String get(Properties config, String field) {
        return StringUtils.strip(config.getProperty(field));
    }

    private static boolean getFlag(Properties config, String field) {
        return Boolean.parseBoolean(get(config, field));
    }

    public boolean pathsSet() {
        return StringUtils.isNoneBlank(systemPath, address1Path, addrIndexPath, cityStatePath, crossRefPath, elotPath, elotIndexPath,
                lacsLinkPath, dpvPath, fnsPath, suiteLinkPath, abrstPath);
    }
}
