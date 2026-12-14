require_relative "enterprise"
require_relative "driver"
require_relative "vehicle"
require_relative "exceptions"

class Main
  def run
    drivers = [Driver.new("driver1@carfleet.ch"), Driver.new("driver2@carfleet.ch")]
    vehicles = [Vehicle.new("VCN001"), Vehicle.new("VCN002")]

    enterprise = Enterprise.new(drivers, vehicles)

    assign(enterprise, "VCN001", "driver1@carfleet.ch")
    assign(enterprise, "VCN001", "driver2@carfleet.ch")
    assign(enterprise, "VCN002", "driver3@carfleet.ch")
    assign(enterprise, "VCN999", "driver2@carfleet.ch")
  end

  def assign(enterprise, chassis_number, email_address)
    print "#{chassis_number} -> #{email_address} : "

    begin
      enterprise.assign_vehicle_to_driver(chassis_number, email_address)
      puts "OK"
    rescue DriverNotFoundException
      puts "conducteur introuvable"
    rescue VehicleNotFoundException
      puts "véhicule introuvable"
    rescue VehicleAlreadyAssignedException
      puts "véhicule déjà attribué"
    end
  end
end

Main.new.run