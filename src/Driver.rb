require_relative "Person"
require_relative "Exceptions"

class Driver < Person
  def initialize(email_address)
    super(email_address)
    @vehicle = nil
  end

  def take_vehicle(vehicle)
    if vehicle.is_available
      @vehicle = vehicle
      vehicle.set_driver(self)
    else
      raise VehicleAlreadyAssignedException
    end
  end
end