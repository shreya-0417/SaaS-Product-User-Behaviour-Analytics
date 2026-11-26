Executive Summary
=================

Overview
--------

This analysis examines 18 months of product data (Jan 2024 – Jun 2025)
spanning 100,000 users and 1.4 million events to identify growth levers for a
B2B SaaS platform.

Key Findings
------------

1. **The largest drop-off is monetisation, not onboarding.**
   Of 100,000 signups, 72,426 create a workspace, 48,353 send an invite and
   33,264 complete a first project; 15,674 then convert to paid. The
   project-to-paid step loses 52.9% of users, more than any onboarding step
   (27.6%, 33.2% and 31.2% respectively), so pricing and packaging are the
   highest-leverage areas after onboarding.

2. **Overall signup-to-paid conversion is 15.7% and is flat by channel.**
   Organic 15.6%, paid search 15.8%, referral 15.7%, partner 15.5% -- a
   spread of about 0.2 percentage points. Channel mix affects volume, not
   conversion quality, so acquisition-channel work should focus on cost and
   volume rather than expecting a conversion premium.

3. **New onboarding experiment lifts activation by 3.2%.**
   The ``onboarding_v2`` treatment produced a statistically significant
   improvement in workspace creation (p < 0.001). The 4.8% relative lift is
   substantial enough to justify a full rollout.

4. **Retention stabilizes around 37% after week 3.**
   Weekly cohort retention drops sharply in weeks 1–2, then plateaus.
   Targeting users in the first two weeks with engagement nudges could
   meaningfully improve long-term retention.

5. **Churn risk is scored, but the tiers are not yet informative.**
   The logistic regression uses ``days_since_last_event``, ``total_events``
   and ``distinct_event_types``. On this synthetic data the predicted
   probabilities average 0.163 and never cross the 0.30 medium-risk
   threshold, so every paid account lands in the low-risk tier. The model and
   pipeline work; the synthetic churn signal is too weak to separate tiers,
   and the thresholds (or the data) need recalibrating before the tiering
   drives customer-success action.

Recommendations
---------------

.. list-table::
   :header-rows: 1
   :widths: 10 45 45

   * - Priority
     - Action
     - Expected Impact
   * - 1
     - Roll out ``onboarding_v2`` to all new users.
     - +3.2% activation rate (statistically validated).
   * - 2
     - Add guided first-project templates to reduce invite → project
       drop-off (31.2% of users are lost there).
     - Addresses the largest onboarding gap before monetisation.
   * - 3
     - Investigate pricing and packaging on the project → paid step, which
       loses 52.9% of users.
     - Largest single conversion gap in the funnel.
   * - 4
     - Trigger engagement emails for users inactive after 7 days.
     - Improve week 1–2 retention before the plateau.
   * - 5
     - Flag high-churn-risk accounts in CRM for customer success outreach.
     - Reduce monthly churn by proactive intervention.
