LIB_DIR = File.expand_path("~/.local/share/fnbash/libs")

$imported = {}
$variables = {}

def evaluate(expr)
  expr = expr.strip

  # Tokenize the expression
  tokens = expr.scan(
    /"(?:\\.|[^"\\])*"|\d+|[a-zA-Z_]\w*|[+\-*\/%()]|\S/
  )

  parse_expression(tokens)
end

def parse_expression(tokens, minimum = 0)
  precedence = {
    "+" => 1,
    "-" => 1,
    "*" => 2,
    "/" => 2,
    "%" => 2
  }

  token = tokens.shift

  case token
  when /\A".*"\z/
    left = token[1...-1]

  when /\A\d+\z/
    left = token.to_i

  when /\A[a-zA-Z_]\w*\z/
    unless $variables.key?(token)
      raise "Undefined variable: #{token}"
    end

    left = $variables[token]

  when "("
    left = parse_expression(tokens)
    raise "Expected ')'" unless tokens.shift == ")"

  when "-"
    left = -parse_expression(tokens, 3)

  else
    raise "Invalid expression: #{token}"
  end

  while tokens.any?
    operator = tokens.first
    priority = precedence[operator]

    break unless priority && priority >= minimum

    tokens.shift
    right = parse_expression(tokens, priority + 1)

    case operator
    when "+"
      if left.is_a?(String) || right.is_a?(String)
        left = left.to_s + right.to_s
      else
        left += right
      end
    when "-"
      left -= right
    when "*"
      left *= right
    when "/"
      left /= right
    when "%"
      left %= right
    end
  end

  if minimum == 0 && tokens.any? && tokens.first != ")"
    raise "Unexpected token: #{tokens.first}"
  end

  left
end

def execute(file)
  unless file && File.file?(file)
    warn "Error: File not found: #{file}"
    return false
  end

  File.readlines(file).each_with_index do |line, i|
    line = line.strip

    begin
      case line

      # Declare variables
      when /^var\s+([a-zA-Z_]\w*)\s*=\s*(.+)$/
        name, expr = $1, $2
        $variables[name] = evaluate(expr)

      # Reassign variables
      when /^([a-zA-Z_]\w*)\s*=\s*(.+)$/
        name, expr = $1, $2

        unless $variables.key?(name)
          raise "Undefined variable: #{name}"
        end

        $variables[name] = evaluate(expr)

      # Print expressions
      when /^print\((.*)\)$/
        puts evaluate($1)

      # Execute shell commands
      when /^exec\((.*)\)$/
        system(evaluate($1).to_s)

      # Stop a process
      when /^kill\((.*)\)$/
        pid = evaluate($1).to_s

        unless pid.match?(/\A[1-9]\d*\z/)
          raise "Invalid process ID"
        end

        system("kill", "--", pid)

      # Import installed libraries
      when /^import\("([a-zA-Z0-9_-]+)"\)$/
        name = $1
        next if $imported[name]

        path = File.join(LIB_DIR, "#{name}.fnb")
        $imported[name] = true

        unless execute(path)
          $imported.delete(name)
          return false
        end

      # Comments and empty lines
      when /^--/, ""
        next

      when "exit"
        exit 0

      else
        raise "Unknown instruction: #{line}"
      end

    rescue StandardError => e
      warn "#{file}:#{i + 1}: #{e.message}"
      return false
    end
  end

  true
end

case ARGV[0]
when "--version"
  puts "FnBash v0.2.0"

when "--help", nil
  puts "FnBash - The Functioning Bash"
  puts "Usage: fnbash <file.fnb>"

else
  exit(execute(ARGV[0]) ? 0 : 1)
end