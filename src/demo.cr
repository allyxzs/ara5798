# Command-line demo for ARA 5798 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5798"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5798.summary(lang)
puts Ara5798.privacy_note(lang)
puts
puts "== Ideas =="
Ara5798::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5798.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5798.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5798.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5798::Task.new("venue", true), Ara5798::Task.new("cake")]
guests = [Ara5798::Guest.new("Ana", 1, true), Ara5798::Guest.new("Bob", 1)]
moments = [Ara5798::Moment.new("19:00", "arrival"), Ara5798::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5798.tasks_done(tasks)}/#{tasks.size} (#{Ara5798.progress(Ara5798.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5798.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5798.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5798.budget_share(195.5, guests.size)}"
puts Ara5798.retrospective(moments, lang)
puts Ara5798.welcome("Allyson", lang)
