# Command-line demo for ARA 5377 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5377"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5377.summary(lang)
puts Ara5377.privacy_note(lang)
puts
puts "== Ideas =="
Ara5377::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5377.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5377.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5377.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5377::Task.new("venue", true), Ara5377::Task.new("cake")]
guests = [Ara5377::Guest.new("Ana", 1, true), Ara5377::Guest.new("Bob", 1)]
moments = [Ara5377::Moment.new("19:00", "arrival"), Ara5377::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5377.tasks_done(tasks)}/#{tasks.size} (#{Ara5377.progress(Ara5377.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5377.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5377.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5377.budget_share(195.5, guests.size)}"
puts Ara5377.retrospective(moments, lang)
puts Ara5377.welcome("Allyson", lang)
