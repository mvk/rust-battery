use crate::platform::traits::BatteryManager;
use crate::Result;

use super::sensors::battery_device;
use super::{SensorsDevice, SensorsIterator};

#[derive(Debug)]
pub struct SensorsManager;

impl BatteryManager for SensorsManager {
    type Iterator = SensorsIterator;

    fn new() -> Result<Self> {
        Ok(Self {})
    }

    fn refresh(&self, device: &mut SensorsDevice) -> Result<()> {
        let sensors = battery_device(device.num(), device.name())?;

        device.refresh(sensors)
    }
}
