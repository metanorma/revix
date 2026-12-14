# frozen_string_literal: true

require "lutaml/lml"
require_relative "revix/version"

module Revix
  class Error < StandardError; end

  # The revision-history model set is declared in LML (revix.lml); the
  # loader compiles it into this namespace: Revix::RevisionHistory,
  # Revision, DateInfo, Contributor, Amendment, Classification,
  # Location, Name, Organization, and Person.
  Lutaml::Lml.load(File.expand_path("revix/revix.lml", __dir__),
                   namespace: self)
end
