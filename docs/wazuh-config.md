# Wazuh Configuration Notes

## Custom Rules

Custom rules are placed in `/var/ossec/etc/rules/local_rules.xml`.

### Example: Detect LSASS Access (T1003.001)

```xml
<rule id="100001" level="12">
  <if_group>sysmon_event10</if_group>
  <field name="win.eventdata.targetImage" type="pcre2">(?i)lsass\.exe</field>
  <description>Possible LSASS memory dump - $(win.eventdata.sourceImage)</description>
  <mitre>
    <id>T1003.001</id>
  </mitre>
</rule>
```

### Example: Detect PowerShell Encoded Command (T1059.001)

```xml
<rule id="100002" level="10">
  <if_group>sysmon_event1</if_group>
  <field name="win.eventdata.commandLine" type="pcre2">(?i)-enc|-encodedcommand</field>
  <description>PowerShell encoded command executed - $(win.eventdata.user)</description>
  <mitre>
    <id>T1059.001</id>
  </mitre>
</rule>
```
