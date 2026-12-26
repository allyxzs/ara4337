# Command-line demo for ARA 4337 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4337"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4337.summary(lang)
puts Ara4337.privacy_note(lang)
puts
puts "== Ideas =="
Ara4337::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4337.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4337.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4337.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4337::Task.new("venue", true), Ara4337::Task.new("cake")]
guests = [Ara4337::Guest.new("Ana", 1, true), Ara4337::Guest.new("Bob", 1)]
moments = [Ara4337::Moment.new("19:00", "arrival"), Ara4337::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4337.tasks_done(tasks)}/#{tasks.size} (#{Ara4337.progress(Ara4337.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4337.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4337.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4337.budget_share(195.5, guests.size)}"
puts Ara4337.retrospective(moments, lang)
puts Ara4337.welcome("Allyson", lang)
