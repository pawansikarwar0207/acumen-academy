<!-- # Cedarbridge Academy: Rails + PostgreSQL school website

Original demonstration branding and content, inspired by the public information architecture of the reference academy. No copied school logo, exact design, accreditation, verified operational claims, third-party payment forms, or student portal credentials are included.

## Features

* 21 public routes: Home, About, Admissions, Academic Programs, Elementary, Middle, High School, Child Programs, Islamic Studies, Arabic, Student Life, Summer Programs, News & Events, Academic Calendar, Family Portal, Apply, Request Info, Schedule Tour, Contact, Careers and Donate.
* HTML5/ERB, custom responsive CSS and vanilla JS; no React, Node.js or frontend build step.
* Motion for JavaScript browser bundle (pin 11.11.13), with native Web Animations fallback and reduced-motion preference. Framer Motion React components are intentionally not used.
* Rails 8.1.4.1, PostgreSQL; server-side form validation and persistence.
* Password-hashed staff authentication, session reset, CSRF, strong parameters; staff-only enquiry management and news/calendar draft/publish.
* Forms capture adult contact details and initial enquiries only. No payment, live emails, actual enrollment decision, direct recruitment process, or student record management is implemented.
* Static preview mirrors the public pages, without actual submission or authentication. Demo data is not sent or stored.

## Quick preview: no Ruby needed

Open preview/index.html directly or serve the preview directory:

    cd preview
    python3 -m http.server 8000

Browse http://localhost:8000. Use only fictitious information on preview forms.

## LOCAL development: Ruby and PostgreSQL

Install Ruby 3.4.8 (or supported Ruby >= 3.2; update .ruby-version to your installed version), PostgreSQL and build headers. Rails 8.1.4.1 was verified against the official Rails release listing on 2026-12-21. Gemfile uses an exact Rails pin. No lockfile was generated because the execution environment had no Ruby/Bundler.

Ubuntu example (Ruby via mise/rbenv separately):

    sudo apt install postgresql postgresql-contrib libpq-dev build-essential
    bundle install
    bin/rails db:prepare
    bin/rails server

If using a local Unix socket with peer authentication, ensure the current Linux user's PostgreSQL role exists and has CREATEDB permission for development and test databases, or set DATABASE_URL and TEST_DATABASE_URL for local credentials. Never use a production database URL for development/test.

Open http://localhost:3000.

## Docker development alternative

Copy .env.example to .env; set a new strong local password and matching URLs. These are local credentials, not production credentials.

    docker compose up --build
    docker compose exec web bin/rails db:prepare

Open http://localhost:3000.

## Staff setup

Create administrator only when explicit environment variables are provided. No default credentials are present. In the local shell:

    read -r -p "Administrator email: " ADMIN_EMAIL
    read -r -s -p "Administrator password (12+ chars): " ADMIN_PASSWORD
    echo
    export ADMIN_EMAIL ADMIN_PASSWORD
    bin/rails db:seed
    unset ADMIN_EMAIL ADMIN_PASSWORD

For Docker use `docker compose exec -e ADMIN_EMAIL -e ADMIN_PASSWORD web bin/rails db:seed` instead, before unsetting. Visit /admin/login. Existing account passwords are not overwritten by seeds.

## Tests

    RAILS_ENV=test bin/rails db:prepare
    bin/rails test

Use a separate test database. Integration tests cover public routes, validations, enquiry creation, staff authorization, updates and content visibility.

## Files and database

- app/controllers, app/models — application/backend
- app/views — ERB pages, shared layout and admin UI
- public/assets — local CSS, vanilla JS and original illustrative image
- config/routes.rb — named application routes
- db/migrate — inquiries, admin_users, announcements tables and indexes
- preview — static offline frontend
- test — Rails model and integration tests

## Production checklist

Configure secure environment variables (DATABASE_URL, SECRET_KEY_BASE), HTTPS, verified school identity/contact details, accessibility and privacy notices, retention and access policies, backups, shared rate limiting for multi-instance deployments, monitoring and a school-approved admissions workflow. Configure any external Family Portal or payment provider only with authorized account details. No real donations or email delivery are enabled. Ensure a secure approach to personal student information; these enquiry forms intentionally avoid student identity and sensitive fields.

**Verification limitation:** Ruby/PostgreSQL are not installed in the source-generation environment. This is a complete source project prepared for local installation, not a tested Rails deployment. Run bundle install, migrations and tests on your machine. Static preview and relative assets can be inspected separately. -->
