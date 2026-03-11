require 'xcodeproj'

project_path = 'Astro.xcodeproj'
project = Xcodeproj::Project.open(project_path)
target = project.targets.first

def add_files_to_group(project, target, group, dir_path)
  Dir.glob("#{dir_path}/*").each do |file_path|
    if File.directory?(file_path)
      group_name = File.basename(file_path)
      subgroup = group.groups.find { |g| g.name == group_name } || group.new_group(group_name, group_name)
      add_files_to_group(project, target, subgroup, file_path)
    elsif File.extname(file_path) == '.swift'
      unless group.files.any? { |f| f.path == File.basename(file_path) }
        file_ref = group.new_file(File.basename(file_path))
        target.add_file_references([file_ref])
      end
    end
  end
end

main_group = project.main_group.groups.find { |g| g.path == 'Astro' }
['Models', 'ViewModels', 'Views', 'Services', 'Utilities'].each do |folder|
  folder_path = "Astro/#{folder}"
  subgroup = main_group.groups.find { |g| g.name == folder } || main_group.new_group(folder, folder)
  add_files_to_group(project, target, subgroup, folder_path)
end

project.save
puts "Xcode project updated."
