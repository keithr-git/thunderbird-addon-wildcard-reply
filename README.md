# Wildcard Reply

This Thunderbird Add-on handles replying to a messages that were sent to a
wildcard address. For example, if you own the domain `mydomain.tld` and have it
set up so that email to `<anything>@mydomain.tld` and/or `<anything>@<anything>.mydomain.tld`
(where `<anything>` matches any valid email address string) is sent to you, this extension
will use any matching recipient address as the sender address when you reply.

An example:

1. You primary mail address is me@mydomain.tld
2. You receive a mail to the address listname@mailinglists.mydomain.tld
3. When you reply to this mail the sender is set to listname@mailinglists.mydomain.tld

## Permissions

These permissions are required by the extension for these reasons:

### `tabs`

Watch for new tabs of type `messageCompose` with an event listener to `browser.tabs.onCreated`. We need
the `tab.id` to fetch the Compose details.

### `compose`

We fetch the Compose details to check if the created message is a reply to a message sent to a subaddress.

If it is a reply we set the From-Address to the subaddress if required.

### `messagesRead`

We fetch the message that the user replies to. The message is needed to get its recipients to check if it
was sent to a subaddress.
