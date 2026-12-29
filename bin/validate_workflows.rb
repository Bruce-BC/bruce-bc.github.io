#!/usr/bin/env ruby
# frozen_string_literal: true

# Checks the static workflow figures: every include points at a workflow in
# _data/workflows.yml, every workflow is used, a page has at most one figure of
# at most five steps, labels stay short enough to read on a phone, and case
# pages carry no audit-report wording or interactive explorer markup.
require "yaml"

MAX_STEPS = 5
AUDIT_WORDS = /inspected|disclosure-safe|execution contract|not-wired/i

root = File.expand_path("..", __dir__)
data = YAML.safe_load(File.read(File.join(root, "_data/workflows.yml")))
errors = []
used = []

Dir[File.join(root, "{_projects,_pages}/*.{md,html}")].sort.each do |path|
  text = File.read(path)
  name = File.basename(path)
  ids = text.scan(/\{%\s*include workflow\.liquid id="(\w+)"/).flatten
  used.concat(ids)
  ids.each { |id| errors << "#{name}: unknown workflow #{id}" unless data.key?(id) }
  errors << "#{name}: #{ids.size} workflow figures, at most one" if ids.size > 1
  errors << "#{name}: leftover explorer or mermaid markup" if text.match?(/project-tool|project_tool_explorer|```mermaid/)
  errors << "#{name}: audit wording: #{text[AUDIT_WORDS]}" if text.match?(AUDIT_WORDS)
end

data.each do |id, workflow|
  steps = workflow["steps"] || []
  errors << "#{id}: #{steps.size} steps, expected 2 to #{MAX_STEPS}" unless steps.size.between?(2, MAX_STEPS)
  steps.each_with_index do |step, index|
    label = step["label"].to_s
    errors << "#{id} step #{index + 1}: empty label" if label.strip.empty?
    errors << "#{id}: label longer than 30 characters: #{label}" if label.length > 30
    errors << "#{id}: note longer than 32 characters: #{step['note']}" if step["note"].to_s.length > 32
  end
  errors << "#{id}: not used on any page" unless used.include?(id)
end

errors << "workflow.liquid: contains a button" if File.read(File.join(root, "_includes/workflow.liquid")).include?("<button")

if errors.empty?
  puts "workflows ok: #{data.size} figures, #{used.size} uses"
else
  warn errors
  exit 1
end
