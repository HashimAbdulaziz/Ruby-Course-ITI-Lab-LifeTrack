class Handler
  def handle(event)
    raise NotImplementedError, "#{self.class}#handle is not implemented"
  end
end
