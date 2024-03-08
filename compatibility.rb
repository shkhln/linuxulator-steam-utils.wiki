#!/usr/bin/env ruby
# encoding: UTF-8

require 'ox'

Ox.default_options = {
  mode:   :generic,
  effort: :tolerant,
  smart: true,
  skip: :skip_off,
  convert_special: true # ?
}

document = Ox.parse(File.read('reports.xml'))
entries  = {}

for report in document.locate('reports/report')
  for entry in report.locate('entry')
    entries[entry['appid']] = {
      appid:  entry['appid'],
      title:  entry['title'],
      state:  entry['state'],
      notes:  entry.nodes.map{|n| n.kind_of?(String) ? n : Ox.dump(n).strip}.join,
      source: report['source'],
      date:   report['date']
    }
  end
end

def tag(name, attrs = {})
  e = Ox::Element.new(name)
  for k, v in attrs
    e[k] = v
  end
  e
end

out = Ox::Document.new
out << Ox::Raw.new(document.locate('header').first.nodes.map{|n| n.kind_of?(String) ? n : Ox.dump(n)}.join.strip.gsub!(/\s+/, ' ') + "\n")
#~ out << Ox::Raw.new(('A'..'Z').map{|a| "<a href=\"##{a}\">#{a}</a>"}.join(' ') + "\n")

table = tag('table')
out << table

table << (
  tag('tr') <<
    (tag('th') << 'Title') <<
    (tag('th') << 'State') <<
    (tag('th') << 'Date' ) <<
    (tag('th') << 'Notes')
)

stats = {playable: 0, broken: 0, meh: 0}

for letter, group in entries.values.sort_by{|e| e[:title].gsub(/^The /, '').downcase}.group_by{|e| e[:title].gsub(/^The /, '').chars.first.upcase}

  for entry, i in group.each_with_index

    row = tag('tr')
    table << row

    # title
    store_link = tag('a', href: "https://store.steampowered.com/app/#{entry[:appid]}") << entry[:title]
    #~ store_link[:id] = letter if i == 0
    row << Ox::Raw.new("<td>#{Ox.dump(store_link).strip}</td>")

    # state
    if entry[:source]
      source_link = tag('a', href: entry[:source]) << entry[:state]
      row << Ox::Raw.new("<td>#{Ox.dump(source_link).strip}</td>")
    else
      row << (tag('td') << entry[:state])
    end

    # date
    row << (tag('td') << entry[:date])

    # notes
    if entry[:notes].strip =~ /\n/
      row << Ox::Raw.new("<td>\n      #{entry[:notes].gsub(/^\s+/, '      ').strip}\n    </td>")
    else
      row << Ox::Raw.new("<td>#{entry[:notes].strip}</td>")
    end

    raise "Unknown state: #{entry[:state]}" if not stats[entry[:state].to_sym]
    stats[entry[:state].to_sym] += 1
  end
end

puts Ox.dump(out).gsub('&amp;nbsp;', '&nbsp;')
STDERR.puts("#{stats.inspect}, total: #{stats.values.sum}")
