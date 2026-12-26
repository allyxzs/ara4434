# Command-line demo for ARA 4434 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4434"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4434.summary(lang)
puts Ara4434.privacy_note(lang)
puts
puts "== Ideas =="
Ara4434::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4434.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4434.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4434.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4434::Task.new("venue", true), Ara4434::Task.new("cake")]
guests = [Ara4434::Guest.new("Ana", 1, true), Ara4434::Guest.new("Bob", 1)]
moments = [Ara4434::Moment.new("19:00", "arrival"), Ara4434::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4434.tasks_done(tasks)}/#{tasks.size} (#{Ara4434.progress(Ara4434.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4434.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4434.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4434.budget_share(195.5, guests.size)}"
puts Ara4434.retrospective(moments, lang)
puts Ara4434.welcome("Allyson", lang)
