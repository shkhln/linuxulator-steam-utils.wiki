
all: Compatibility.md

Compatibility.md: reports.xml compatibility.rb
	./compatibility.rb > $(.TARGET).tmp && mv $(.TARGET).tmp $(.TARGET)
