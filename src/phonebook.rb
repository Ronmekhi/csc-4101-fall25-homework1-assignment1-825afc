class PhoneBook
  def initialize
    # Store all entries as an array that includes hashes
    # Each entry: {name: "Name", number: "NNN-NNN-NNNN", listed: true/false}
    @entries = []
  end

  def add(name, number, is_listed)
    # Validate number format NNN-NNN-NNNN
    return false unless number =~ /^\d{3}-\d{3}-\d{4}$/

    # Cannot add if name already exists
    return false if @entries.any? { |e| e[:name] == name }

    # If adding as listed, ensure number isn't already listed
    if is_listed
      return false if @entries.any? { |e| e[:number] == number && e[:listed] }
    end

    # Add entry
    @entries << { name: name, number: number, listed: is_listed }
    true
  end

  def lookup(name)
    # Return number if listed
    entry = @entries.find { |e| e[:name] == name && e[:listed] }
    entry ? entry[:number] : nil
  end

  def lookupByNum(number)
    # Return name if listed
    entry = @entries.find { |e| e[:number] == number && e[:listed] }
    entry ? entry[:name] : nil
  end

  def namesByAc(areacode)
    # Return all names with numbers starting with given area code
    result = []
    for e in @entries
      result << e[:name] if e[:number].start_with?(areacode)
    end
    result
  end
end
