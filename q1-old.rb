# 1. How would you (in a controller method) assign to @country the Country named ‘France’?
@country = Country.find_by_name("France")

# 2. How would you assign to @cities an Array of all the cities in France?
@cities = @country.cities

# 3. How would you assign to @bars an Array of all the bars in France?
# Bars belong to cities, so match on bars.city_id (not bars.id).
@bars = Bar.where(:city_id => @cities).to_a
# OR (preferred)
# Edit country.rb
# Country has_many :bars, :through => :cities
@bars = @country.bars.to_a

# 4. How would you assign to @directory an Array of the names of all the bars in France, sorted?
@directory = @country.bars.order("bars.name ASC").pluck(:name)
