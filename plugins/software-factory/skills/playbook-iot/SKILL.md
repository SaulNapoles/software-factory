---
name: playbook-iot
description: Playbook for embedded and IoT - ESP32/PlatformIO/ESP-IDF, Raspberry Pi edge, Zephyr/FreeRTOS, MQTT, BLE, OTA updates, provisioning, power and fleet observability. Use for firmware and device-to-cloud systems.
disable-model-invocation: true
---

# Embedded / IoT playbook

## Pick hardware & stack
- **ESP32 family** (ESP-IDF/Arduino/PlatformIO/MicroPython): Wi-Fi/BLE products, fast prototyping, low cost.
- **Raspberry Pi / Linux edge**: heavier compute, camera/AI at the edge, containers.
- **Zephyr / FreeRTOS** on Nordic/STM32 etc.: real-time, low power, certified-product paths. **Rust embedded** for safety-critical logic.
Choose by power budget, connectivity, certification (CE/FCC/Bluetooth SIG), unit cost and the team's toolchain skills.

## Architecture
Hardware abstraction layer (HAL) so core logic is **unit-testable on the host**; state machines for device behavior; bounded memory, no unbounded allocation in loops; watchdog + safe boot/recovery; clear separation device ↔ gateway ↔ cloud.

## Connectivity & data
MQTT (TLS, per-device credentials, QoS choice, retained/last-will) or CoAP/HTTP; BLE for phone pairing (GATT profile design, bonding); versioned message schemas (Protobuf/CBOR/JSON); offline buffering with backoff; time sync.

## Provisioning & security
Unique device identity (certificates/secure element), claim/provisioning flow, no default passwords, secure boot and flash encryption where available, debug ports locked in production, **signed and rollback-capable OTA** (A/B partitions), SBOM and update policy for the product lifetime.

## Power
Sleep modes, event-driven wake, batch transmissions, measure current with a power profiler; budget battery life with margin.

## Cloud side
Device registry, ingestion (AWS IoT Core/Azure IoT Hub/EMQX/Mosquitto + backend), rules/alerts, time-series storage, fleet dashboard (heartbeat, firmware version, error counters), remote config and staged OTA rollouts with automatic halt on failure rates.

## Testing
Host unit tests, protocol simulators, hardware-in-the-loop bench for integration, soak tests (memory/leaks), RF/field tests, failure injection (power loss during OTA). **The sandbox cannot flash hardware**: always deliver a bring-up checklist and mark behavior UNVERIFIED ON HARDWARE.
