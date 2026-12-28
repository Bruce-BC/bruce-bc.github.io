#!/usr/bin/env ruby
# frozen_string_literal: true

# Checks the static workflow figures: every include points at a workflow in
# _data/workflows.yml, every workflow is used, labels stay short enough to read
# on a phone, and no interactive explorer markup is left behind.
require "yaml"

root = File.expand_path("..", __dir__)
data = YAML.safe_load(File.read(File.join(root, "_data/workflows.yml")))
errors = []
used = []

Dir[File.join(root, "{_projects,_pages}/*.md")].sort.each do |path|
  text = File.read(path)
  name = File.basename(path)
  text.scan(/\{%\s*include workflow\.liquid id="(\w+)"/) do |(id)|
    used << id
    errors << "#{name}: unknown workflow #{id}" unless data.key?(id)
  end
  errors << "#{name}: leftover explorer or mermaid markup" if text.match?(/project-tool|project_tool_explorer|```mermaid/)
end

data.each do |id, workflow|
  steps = workflow["steps"] || []
  errors << "#{id}: fewer than two steps" if steps.size < 2
  errors << "#{id}: more than nine steps" if steps.size > 9
  steps.each_with_index do |step, index|
    stops = step["stops"] || []
    errors << "#{id} step #{index + 1}: no stops" if stops.empty?
    errors << "#{id} step #{index + 1}: more than three parallel stops" if stops.size > 3
    stops.each do |stop|
      label = stop["label"].to_s
      errors << "#{id} step #{index + 1}: empty label" if label.strip.empty?
      errors << "#{id}: label longer than 40 characters: #{label}" if label.length > 40
      errors << "#{id}: tool line longer than 36 characters: #{stop['tools']}" if stop["tools"].to_s.length > 36
    end
  end
  errors << "#{id}: not used on any page" unless used.include?(id)
end

include_text = File.read(File.join(root, "_includes/workflow.liquid"))
errors << "workflow.liquid: contains a button" if include_text.include?("<button")

if errors.empty?
  puts "workflows ok: #{data.size} figures, #{used.size} uses"
else
  warn errors
  exit 1
end
