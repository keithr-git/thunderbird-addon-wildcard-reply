FILES	:= README.md manifest.json wildcard-reply.js images/internet-16px.png \
	   images/internet-32px.png images/internet.png \
	   lib/README.txt lib/email-addresses.js

wildcard-reply.xpi: $(FILES)
	zip $@ $(FILES)
