# Command-line demo for ARA 5613 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5613"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5613.summary(lang)
puts Ara5613.privacy_note(lang)
puts
puts "== Ideas =="
Ara5613::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5613.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5613.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5613.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5613::Task.new("venue", true), Ara5613::Task.new("cake")]
guests = [Ara5613::Guest.new("Ana", 1, true), Ara5613::Guest.new("Bob", 1)]
moments = [Ara5613::Moment.new("19:00", "arrival"), Ara5613::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5613.tasks_done(tasks)}/#{tasks.size} (#{Ara5613.progress(Ara5613.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5613.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5613.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5613.budget_share(195.5, guests.size)}"
puts Ara5613.retrospective(moments, lang)
puts Ara5613.welcome("Allyson", lang)
