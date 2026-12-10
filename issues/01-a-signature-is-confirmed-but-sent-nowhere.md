# 01 — A signature is confirmed but sent nowhere

**Status:** rejected
**Type:** feature
**Priority:** high
**Area:** Signatures
**Summary:** The form on sign.html sends a signature nowhere, yet tells the person signing that it has been received and gives them a reference number, and no signature is ever stored, verified or published.

## Problem

The form on `public/sign.html` asks for a name, an organization, a role and an email address, and
for the acceptance of the manifesto. Its attribute `data-endpoint` is empty, and the script of the
page then sends nothing: it only hides the form and shows "Your signature has been received and is
pending verification", with a reference number `GM-<year>-<five digits>` drawn at random in the
browser. The page promises that the signature "will be published once your details have been
verified", but nothing stores a signature, nothing verifies the details, and no page lists the
signatures.

## Why it matters

Every person who signs is told something that is not true, and their signature is lost. The
reference number refers to nothing and may be drawn twice. As long as the form collects nothing,
the manifesto has no list of signatories to show, and once it does collect, it holds names and
email addresses, which need a privacy policy the website does not have yet.

## Considerations

- A form service as the endpoint: no code of our own, but the data lie with a third party, which
  needs a contract for processing them, and the website would depend on that service.
- A small backend of our own on the server the website is deployed to by `scripts/deploy.sh`: the
  data stay with us, but the website is no longer static pages alone, and the backend needs storage,
  protection against bots and its own operation.
- Verification by a confirmation link sent to the email address, before a signature counts and is
  published; the email address itself is never published.
- The reference number is given by whatever stores the signature, not by the browser.
- Until signatures are collected, the form could say so instead of confirming anything.

## Done when

- A submitted signature is stored, and the confirmation is shown only once it is.
- The reference number is unique and identifies the stored signature.
- A signature is published only after its email address has been confirmed, without that address.
- The website has a privacy policy that covers the signatures, linked from the form.

## History

**2026-12-10** Opened, replacing the issue 01 taken over with the issue tracking from another
project; recorded from the form and the script of `public/sign.html` as they are.

**2026-12-10** Rejected: signatures are not stored, verified or published, in keeping with the
manifesto, which values comprehensive documentation over working software. What was wrong is that
the page claimed otherwise; it now says what it does. A notice above the form tells the person
signing that signatures are not collected, that nothing they enter is sent or stored, and that this
is a known and documented limitation. The form stays, so that the process of signing is complete;
after it is submitted, the page says that the signature has been documented as not received, and
issues no reference number. The fields have no name, so that nothing is submitted even without the
script, and the endpoint and the script that sent to it are gone. Since no personal data are
collected, the website needs no privacy policy for the signatures.
