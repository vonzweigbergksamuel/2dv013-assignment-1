## Part 2 - sv222rr

### Difference (Continuous Delivery vs Continuous Deployment):

Continuous Delivery keeps code always ready to release, but a human decides when to deploy. Continuous Deployment goes one step further: every change that passes automated tests is deployed to production automatically, with no manual approval.

### Risk:

A bad change can go live automatically and break the site right away, causing downtime. The risks of this could be mitigated by for example running tests etc, during pipelines, or by running everything through a staging environment first.

### Benefit:

Updates go live as soon as they pass checks. Smaller, frequent releases give faster feedback and make issues easier to spot and roll back.
