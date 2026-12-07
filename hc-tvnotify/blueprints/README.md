# TVNotify blueprints for Home Assistant

1. In TVNotify: Settings > Home Assistant > **Register this TV** (note the `notify.mobile_app_<name>` service it shows).
2. In Home Assistant: Settings > Automations & Scenes > Blueprints > **Import Blueprint**, paste a raw URL below.
3. Create an automation from the blueprint, pick the trigger, enter the TV notify service, save.

| Blueprint | Does |
|-----------|------|
| `tvnotify_notify.yaml` | Message (optional picture) on the TV when anything triggers |
| `tvnotify_camera_popup.yaml` | Live camera popup on the TV for N seconds (Frigate camera name) |

Data fields TVNotify understands in `notify.mobile_app_<tv>` calls: `title`, `message`, `data.image`, `data.tag`,
`data.priority` (`high`), `data.clickAction`, `data.camera` (or `data.entity_id`), `data.duration` (seconds, 5-300).
Camera popups need TVNotify's Frigate monitor running.
