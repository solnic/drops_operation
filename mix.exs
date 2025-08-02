defmodule Drops.Operation.MixProject do
  use Mix.Project

  @source_url "https://github.com/solnic/drops_operation"
  @version "0.2.1"
  @license "LGPL-3.0-or-later"

  def project do
    [
      app: :drops_operation,
      version: @version,
      elixir: "~> 1.14",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      licenses: [@license],
      description: ~S"""
      Tools for working with data effectively - data contracts using types, schemas, domain validation rules, type-safe casting, and more.
      """,
      links: %{"GitHub" => @source_url},
      package: package(),
      docs: docs(),
      source_url: @source_url,
      consolidate_protocols: Mix.env() == :prod,
      elixir_paths: elixir_paths(Mix.env()),
      preferred_cli_env: [
        "drops.example": :dev,
        "drops.examples": :dev,
        drops: :dev
      ]
    ]
  end

  def elixir_paths(:test) do
    ["lib", "test/support"]
  end

  def elixir_paths(:dev) do
    ["lib", "test/support", "examples"]
  end

  def elixir_paths(_) do
    ["lib"]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      mod: {Drops.Operation.Application, []},
      extra_applications: [:logger],
      registered: [Drops.Operation.Supervisor]
    ]
  end

  defp package() do
    [
      name: "drops_operation",
      files: ~w(lib/drops .formatter.exs mix.exs README* LICENSE CHANGELOG.md),
      licenses: [@license],
      links: %{"GitHub" => "https://github.com/solnic/drops_operation"}
    ]
  end

  defp docs do
    [
      main: "readme",
      source_ref: "v#{@version}",
      extra_section: "GUIDES",
      source_url: @source_url,
      skip_undefined_reference_warnings_on: ["CHANGELOG.md"],
      extras: [
        "README.md",
        "CHANGELOG.md"
      ],
      groups_for_modules: [
        Operations: [
          Drops.Operation,
          Drops.Operation.Command,
          Drops.Operation.Extensions.Command,
          Drops.Operation.Extensions.Params,
          Drops.Operation.Extensions.Ecto
        ]
      ]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:drops, github: "solnic/drops"},
      {:nimble_options, "~> 1.0"},
      {:telemetry, "~> 1.0"},
      {:ex_doc, ">= 0.0.0", only: :dev, runtime: false},
      {:credo, "~> 1.6", only: [:dev, :test], runtime: false},
      {:doctor, "~> 0.21.0", only: :dev},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false},
      {:ecto, "~> 3.10", optional: true},
      {:ecto_sql, "~> 3.10", optional: true},
      {:ecto_sqlite3, "~> 0.12", only: [:test, :dev]},
      {:phoenix_html, "~> 4.0", only: [:test], runtime: false, optional: true},
      {:phoenix_ecto, "~> 4.0", only: [:test], runtime: false, optional: true}
    ]
  end
end
