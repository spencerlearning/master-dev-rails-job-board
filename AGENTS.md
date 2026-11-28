This is a Ruby on Rails 8.1.4 app. Follow Rails conventions and the defaults that ship with it.

## Overview

We build Rails applications that prioritize simplicity, clarity, and maintainability. We trust Rails conventions rather than fighting them. We name things after business domains, not technical patterns. We avoid over-architecture.

Generated code should:

- Follow Rails conventions (not fight the framework)
- Use domain language (Participant, not User; Cloud, not GeneratedImage)
- Keep logic at the right layer (models handle data, controllers handle HTTP, jobs coordinate workflows)
- Be readable without comments

## Stack

- Hotwire (Turbo + Stimulus), Importmap, Propshaft – no Node build step
- Solid Queue (jobs), Solid Cache, Solid Cable
- Minitest with fixtures – no RSpec, no FactoryBot
