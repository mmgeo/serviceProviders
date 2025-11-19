puts "Seeding service marketplace data..."

service_categories = [
  { name: "Electricians", description: "Home rewiring, switchboard fixes, and lighting installations." },
  { name: "Plumbers", description: "Pipe repairs, leak detection, and bathroom renovations." },
  { name: "AC Technicians", description: "Split/duct AC installation, gas refills, and servicing." },
  { name: "TV Mechanics", description: "LED/LCD repairs, mounting, and calibration." },
  { name: "Appliance Experts", description: "Washing machines, refrigerators, ovens, and more." }
].map do |attrs|
  ServiceCategory.find_or_create_by!(name: attrs[:name]) do |category|
    category.description = attrs[:description]
  end
end

locations = [
  { name: "Changanacherry", region: "Kottayam" },
  { name: "Kottayam", region: "Kottayam" },
  { name: "Thiruvalla", region: "Pathanamthitta" }
].map { |attrs| Location.find_or_create_by!(attrs) }

providers = [
  { name: "Bright Spark Electric Co.", contact_number: "+91-5878179059", service_area: "Kottayam", location: locations[0], category: "Electricians" },
  { name: "PipeRight Solutions", contact_number: "+91-9762842611", service_area: "Kottayam", location: locations[0], category: "Plumbers" },
  { name: "CoolBreeze Experts", contact_number: "+91-8824187400", service_area: "Kottayam", location: locations[1], category: "AC Technicians" },
  { name: "SignalFix TV Care", contact_number: "+91-2946183324", service_area: "Pathanamthitta", location: locations[1], category: "TV Mechanics" },
  { name: "EcoWash Appliance Care", contact_number: "+91-9351423825", service_area: "Pathanamthitta", location: locations[2], category: "Appliance Experts" },
  { name: "Rapid Flow Plumbing", contact_number: "+91-7352587914", service_area: "Pathanamthitta", location: locations[2], category: "Plumbers" }
]

providers.each do |attrs|
  category = ServiceCategory.find_by!(name: attrs.delete(:category))
  ServiceProvider.find_or_create_by!(
    name: attrs[:name],
    contact_number: attrs[:contact_number]
  ) do |provider|
    provider.service_category = category
    provider.location = attrs[:location]
    provider.service_area = attrs[:service_area]
  end
end

puts "Seed data ready. Run `bin/rails db:setup` to load everything."

