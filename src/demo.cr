# Command-line demo for ARA 5264 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5264"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5264.summary(lang)
puts Ara5264.privacy_note(lang)
puts
puts "== Ideas =="
Ara5264::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5264.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5264.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5264.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5264::Task.new("venue", true), Ara5264::Task.new("cake")]
guests = [Ara5264::Guest.new("Ana", 1, true), Ara5264::Guest.new("Bob", 1)]
moments = [Ara5264::Moment.new("19:00", "arrival"), Ara5264::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5264.tasks_done(tasks)}/#{tasks.size} (#{Ara5264.progress(Ara5264.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5264.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5264.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5264.budget_share(195.5, guests.size)}"
puts Ara5264.retrospective(moments, lang)
puts Ara5264.welcome("Allyson", lang)
