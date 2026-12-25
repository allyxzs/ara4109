# Command-line demo for ARA 4109 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4109"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4109.summary(lang)
puts Ara4109.privacy_note(lang)
puts
puts "== Ideas =="
Ara4109::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4109.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4109.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4109.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4109::Task.new("venue", true), Ara4109::Task.new("cake")]
guests = [Ara4109::Guest.new("Ana", 1, true), Ara4109::Guest.new("Bob", 1)]
moments = [Ara4109::Moment.new("19:00", "arrival"), Ara4109::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4109.tasks_done(tasks)}/#{tasks.size} (#{Ara4109.progress(Ara4109.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4109.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4109.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4109.budget_share(195.5, guests.size)}"
puts Ara4109.retrospective(moments, lang)
puts Ara4109.welcome("Allyson", lang)
