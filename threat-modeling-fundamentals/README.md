# Threat Modeling Fundamentals

Four written threat-modeling exercises, each applying a different technique to a different
system.

| File | System | Techniques and content |
|---|---|---|
| `0-ecommerce_platform.md` | E-commerce platform | Three STRIDE threats for checkout, trust boundaries, SQL injection in product search scored with DREAD (damage, reproducibility, exploitability, affected users, discoverability) and mitigations |
| `1-healthcare_mobile_app.md` | Healthcare mobile app | Most critical asset through the CIA triad, STRIDE analysis of the "message healthcare providers" feature, five prioritized controls (MFA, access control, encryption, audit logging, API validation) |
| `2-iot_smart_thermostat.md` | IoT smart thermostat | IoT-specific threats (physical tampering, debug interfaces, default credentials, firmware and OTA update risks), attack chain from physical access, secure OTA controls (code signing, secure boot, rollback protection, key management) |
| `3-financial_trading_platform.md` | Financial trading platform | CIA priority and the security/performance trade-off, threat model of the "automated trading rules" feature, defense-in-depth controls after account compromise |
