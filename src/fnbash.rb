VERSION = "1.0.0"

def execute(file)
  lines = File.readlines(file)

  lines.each do |line|
    line = line.strip

    case line
    when /^print\("(.*)"\)$/
      puts $1

    when /^exec\("(.*)"\)$/
      system($1)

    when /^kill\("(\d+)"\)$/
      system("kill", "--", $1)

    when /^--/
      next

    when ""
      next

    when "exit"
      break

    else
      puts "Syntax error: #{line}"
      break
    end
  end
end

if ARGV[0] == "run"
  execute(ARGV[1])
elsif ARGV[0] == "--version"
  puts VERSION
end