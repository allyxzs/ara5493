# Command-line demo for ARA 5493 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5493"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5493.summary(lang)
puts Ara5493.privacy_note(lang)
puts
puts "== Ideas =="
Ara5493::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5493.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5493.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5493.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5493::Task.new("venue", true), Ara5493::Task.new("cake")]
guests = [Ara5493::Guest.new("Ana", 1, true), Ara5493::Guest.new("Bob", 1)]
moments = [Ara5493::Moment.new("19:00", "arrival"), Ara5493::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5493.tasks_done(tasks)}/#{tasks.size} (#{Ara5493.progress(Ara5493.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5493.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5493.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5493.budget_share(195.5, guests.size)}"
puts Ara5493.retrospective(moments, lang)
puts Ara5493.welcome("Allyson", lang)
