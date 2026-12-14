require_relative "exceptions"

class Enterprise
  def initialize(drivers, vehicles)
    @drivers = drivers
    @vehicles = vehicles
  end

  def assign_vehicle_to_driver(chassis_number, driver_email_address)
    driver = driver_by_email_address(driver_email_address)
    vehicle = vehicle_by_chassis_number(chassis_number)
    driver.take_vehicle(vehicle)
  end

  private

  def driver_by_email_address(driver_email_address)
    @drivers.each do |driver|
      if driver.get_email_address == driver_email_address
        return driver
      end
    end

    raise DriverNotFoundException
  end

  def vehicle_by_chassis_number(chassis_number)
    @vehicles.each do |vehicle|
      if vehicle.get_chassis_number == chassis_number
        return vehicle
      end
    end

    raise VehicleNotFoundException
  end
end