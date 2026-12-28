# Terraform Provider for Open WebUI

A Terraform provider that manages [Open WebUI](https://openwebui.com) resources
through its REST API. Declaratively manage knowledge bases, models, prompts,
groups, tools, skills, pipelines, functions, files, model connections, and
admin-level configuration (authentication, retrieval and web search, images,
audio, tasks, and more) in any Open WebUI deployment.

- **Provider address:** `registry.terraform.io/jacksoncurrie/openwebui`
- **Module path:** `github.com/jacksoncurrie/terraform-provider-openwebui`

This is an independently maintained fork of
[Docktape's Terraform provider](https://github.com/docktape/terraform-provider-openwebui).
Many thanks to Docktape and the original contributors for doing the heavy
lifting: they built the provider, its resource coverage, and the testing and
release foundation on which this fork stands.

Our goal is to support more Open WebUI features and keep the provider tested
and current as new Open WebUI versions are released. See
[COMPATIBILITY.md](COMPATIBILITY.md) for the provider versioning and Open WebUI
support policy, including migration from `docktape/openwebui`.

## Compatibility

| Component  | Requirement                                                    |
| ---------- | -------------------------------------------------------------- |
| Terraform  | 1.6 or newer                                                   |
| Open WebUI | Latest stable minor and previous stable minor; see the matrix |
| Go         | 1.25+ (only required to build the provider)                    |

Only Open WebUI versions exercised by the live acceptance suite are advertised
as tested. Older versions may work but receive no compatibility guarantee.

| Provider release            | Open WebUI versions verified by acceptance CI |
| --------------------------- | --------------------------------------------- |
| v2.0.0 (not yet released)   | 0.14.x validation in progress                 |

Every published release will list its exact tested Open WebUI versions here
and in its GitHub release notes. The provider's own version follows SemVer and
is intentionally independent of Open WebUI's version numbers. See
[COMPATIBILITY.md](COMPATIBILITY.md) for the support and state-upgrade policy.

### Staying on an older Open WebUI version

Keep using the newest provider release whose notes name your Open WebUI
version, and pin that provider version. You can keep that tested pairing for as
long as it meets your needs, but do not update the provider until a newer
release lists your server version. Compatibility with an old pairing does not
imply that new fixes will be backported to it.

```hcl
openwebui = {
  source = "jacksoncurrie/openwebui"

  # Example for the planned initial release. Use a published release whose
  # notes name your exact Open WebUI version.
  version = "2.0.0"
}
```

## Provider Configuration

```hcl
terraform {
  required_providers {
    openwebui = {
      source  = "jacksoncurrie/openwebui"
      version = "~> 2.0"
    }
  }
}

provider "openwebui" {
  endpoint = "https://openwebui.example.com"
  token    = var.openwebui_token
}

variable "openwebui_token" {
  type        = string
  sensitive   = true
  description = "Admin API token for the Open WebUI instance."
}
```

| Argument               | Env var              | Required | Description                                                           |
| ---------------------- | -------------------- | -------- | --------------------------------------------------------------------- |
| `endpoint`             | `OPENWEBUI_ENDPOINT` | Yes      | Base URL of the instance, e.g. `https://openwebui.example.com`.       |
| `token`                | `OPENWEBUI_TOKEN`    | Yes      | Bearer token used to authenticate API requests (sensitive).           |
| `insecure_skip_verify` | `OPENWEBUI_INSECURE` | No       | Disable TLS certificate verification. Not recommended for production. |

## Resources

| Resource                               | Description                                        |
| -------------------------------------- | -------------------------------------------------- |
| `openwebui_knowledge`                  | Knowledge base entries                             |
| `openwebui_knowledge_file`             | File attachments on a knowledge base               |
| `openwebui_model`                      | Custom model definitions                           |
| `openwebui_prompt`                     | Reusable prompt commands                           |
| `openwebui_group`                      | User groups with permissions                       |
| `openwebui_tool`                       | Python tools                                       |
| `openwebui_tool_valves`                | Settings (valves) for a tool                       |
| `openwebui_skill`                      | Reusable instructional skills exposed to models    |
| `openwebui_pipeline`                   | Pipeline registrations                             |
| `openwebui_pipeline_valves`            | Settings (valves) for a pipeline                   |
| `openwebui_function`                   | Python functions                                   |
| `openwebui_function_valves`            | Settings (valves) for a function                   |
| `openwebui_file`                       | Uploaded files                                     |
| `openwebui_openai_connections`         | OpenAI-compatible model connections                |
| `openwebui_ollama_connections`         | Ollama model connections                           |
| `openwebui_connections_config`         | Direct connection settings                         |
| `openwebui_tool_servers_config`        | External tool server registrations                 |
| `openwebui_terminal_servers_config`    | Terminal server connections                        |
| `openwebui_code_execution_config`      | Code execution and interpreter settings            |
| `openwebui_models_config`              | Default model ordering and default model settings  |
| `openwebui_tasks_config`               | Title, tag, autocomplete, and follow-up generation |
| `openwebui_chat_config`                | Chat context-compaction settings                   |
| `openwebui_evaluation_arena_config`    | Evaluation arena settings                          |
| `openwebui_subagents_config`           | Sub-agent orchestration settings                   |
| `openwebui_suggestions_config`         | Default prompt suggestions                         |
| `openwebui_banners_config`             | UI announcement banners                            |
| `openwebui_admin_config`               | Signup, API key, JWT, and feature toggles          |
| `openwebui_ldap_config`                | LDAP authentication toggle                         |
| `openwebui_ldap_server_config`         | LDAP server connection and group sync              |
| `openwebui_oauth_config`               | Generic OIDC provider and OAuth mapping            |
| `openwebui_oauth_client`               | OAuth client registrations                         |
| `openwebui_images_config`              | Image generation and editing engines               |
| `openwebui_audio_config`               | Text-to-speech and speech-to-text engines          |
| `openwebui_retrieval_config`           | Document retrieval (RAG) settings                  |
| `openwebui_web_search_config`          | Web search engines and web page loader             |
| `openwebui_retrieval_embedding_config` | Embedding engine, model, and connections           |
| `openwebui_config_import`              | Bulk configuration restore                         |

## Data Sources

| Data Source                          | Description                                    |
| ------------------------------------ | ---------------------------------------------- |
| `openwebui_model`                    | Look up a model by name or ID                  |
| `openwebui_knowledge`                | Look up a knowledge base by name or ID         |
| `openwebui_prompt`                   | Look up a prompt by command or ID              |
| `openwebui_group`                    | Look up a group by name or ID                  |
| `openwebui_tool`                     | Look up a tool by name or ID                   |
| `openwebui_skill`                    | Look up a skill by name or ID                  |
| `openwebui_pipeline`                 | Look up a pipeline by name or ID               |
| `openwebui_file`                     | Look up a single uploaded file                 |
| `openwebui_files`                    | List uploaded files                            |
| `openwebui_user`                     | Look up a user by email or ID                  |
| `openwebui_config_export`            | Export the current Open WebUI configuration    |
| `openwebui_tool_server_verify`       | Verify connectivity to an external tool server |
| `openwebui_terminal_server_verify`   | Probe a terminal server and detect its type    |
| `openwebui_openai_connection_verify` | Verify an OpenAI-compatible connection         |
| `openwebui_ollama_connection_verify` | Verify an Ollama connection                    |

Full per-resource and per-data-source documentation is in [`docs/`](docs), with
runnable configurations under [`examples/`](examples).

## Usage Examples

### Knowledge base

```hcl
resource "openwebui_knowledge" "example" {
  name        = "Support FAQ"
  description = "Knowledge base backing the support chatbot"

  read_groups  = ["Support"]
  write_groups = ["Support"]
}
```

### Model

```hcl
resource "openwebui_model" "example" {
  model_id      = "custom-rag"
  name          = "Custom RAG Model"
  base_model_id = "llama3.2"
  is_active     = true
  hidden        = false
  description   = "RAG-tuned model for the internal knowledge base"

  read_groups  = ["Support"]
  write_groups = ["Support"]

  params {
    temperature = 0.1
    num_ctx     = 4096
  }

  capabilities {
    vision     = false
    web_search = true
  }
}
```

### Group

```hcl
resource "openwebui_group" "example" {
  name        = "Support"
  description = "Support team access group"

  users = [
    "alice@example.com",
    "bob@example.com",
  ]

  permissions = {
    workspace = {
      models    = true
      knowledge = true
      prompts   = true
      tools     = false
    }
    chat = {
      file_upload = true
      delete      = true
      edit        = true
    }
    features = {
      web_search = true
    }
    access_grants = {
      allow_users = true
    }
    settings = {
      interface = true
    }
  }
}
```

### Prompt

```hcl
resource "openwebui_prompt" "example" {
  command   = "summarize"
  name      = "Summarise text"
  content   = "Summarise the following in three bullet points:\n\n{{text}}"
  is_active = true
  tags      = ["productivity", "writing"]
}
```

## License

This provider is distributed under the terms of the [Mozilla Public License 2.0](LICENSE) (MPL-2.0).

