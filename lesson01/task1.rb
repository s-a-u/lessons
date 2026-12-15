puts "Как Вас зовут?"
name = gets.chomp

puts "#{name}, введите Ваш рост"
hight = gets.chomp
puts"Ваш рост-#{hight}"
weight = hight.to_i - 110

if weight < 0
  puts"Ваш вес уже оптимальный"
else
  puts"Ваш идеальный вес #{weight}"
end
