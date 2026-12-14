class Vehicle
  def initialize(chassis_number)
    @chassis_number = chassis_number
    @driver = nil
  end

  def get_chassis_number
    return @chassis_number
  end

  def is_available
    return @driver == nil
  end

  def set_driver(driver)
    @driver = driver
  end
end