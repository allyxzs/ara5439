# Command-line demo for ARA 5439 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5439"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5439.summary(lang)
puts Ara5439.privacy_note(lang)
puts
puts "== Ideas =="
Ara5439::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5439.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5439.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5439.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5439::Task.new("venue", true), Ara5439::Task.new("cake")]
guests = [Ara5439::Guest.new("Ana", 1, true), Ara5439::Guest.new("Bob", 1)]
moments = [Ara5439::Moment.new("19:00", "arrival"), Ara5439::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5439.tasks_done(tasks)}/#{tasks.size} (#{Ara5439.progress(Ara5439.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5439.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5439.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5439.budget_share(195.5, guests.size)}"
puts Ara5439.retrospective(moments, lang)
puts Ara5439.welcome("Allyson", lang)
