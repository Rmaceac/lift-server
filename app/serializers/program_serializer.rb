class ProgramSerializer
  def initialize(program)
    @program = program
  end

  def summary
    { id: @program.id, name: @program.name, isCurrent: @program.is_current }
  end
end
