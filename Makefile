TARGET	:= wildcard-reply.xpi
FILES	:= README.md manifest.json wildcard-reply.js images/internet-16px.png \
	   images/internet-32px.png images/internet.png \
	   lib/README.txt lib/email-addresses.js

$(TARGET): $(FILES)
	zip $@ $(FILES)

CLEAN_FILES	:= $(wildcard $(TARGET))
clean:
ifdef CLEAN_FILES
	$(RM) $(CLEAN_FILES)
endif
