local project_file = vim.fn.stdpath("config") .. "/projects.txt"

local default_projects = {
  "~/Documents/UnrealProjects/*",
  "~/Documents/GitHub/*",
  "~/Documents/Projects/*",
  "~/AppData/Local/nvim",
}

-- Read manually registered projects
local function read_projects()
  if vim.fn.filereadable(project_file) == 1 then
    return vim.fn.readfile(project_file)
  end

  return {}
end

-- Normalize paths for Windows
local function normalize(path)
  return vim.fs.normalize(vim.fn.fnamemodify(
    vim.fn.expand(path), ":p"
  ))
end

-- Combine default and manually registered projects
local function get_projects()
  local projects = vim.deepcopy(default_projects)
  vim.list_extend(projects, read_projects())
  return projects
end

-- Register a project
local function add_project(path)
  path = normalize(path)

  if vim.fn.isdirectory(path) ~= 1 then
    vim.notify("Invalid project directory", vim.log.levels.ERROR)
    return
  end

  local projects = read_projects()

  for _, project in ipairs(projects) do
    if normalize(project):lower() == path:lower() then
      vim.notify("Project already registered", vim.log.levels.WARN)
      return
    end
  end

  table.insert(projects, path)
  vim.fn.writefile(projects, project_file)

  vim.notify(
    "Project added: " .. path .. "\nRestart Neovim to refresh projects.",
    vim.log.levels.INFO
  )
end

-- Remove a manually registered project
local function remove_project()
  local projects = read_projects()

  if #projects == 0 then
    vim.notify("No manually registered projects")
    return
  end

  vim.ui.select(projects, {
    prompt = "Remove project:",
  }, function(_, index)
    if not index then
      return
    end

    local removed = table.remove(projects, index)
    vim.fn.writefile(projects, project_file)

    vim.notify(
      "Project removed: " .. removed
        .. "\nRestart Neovim to refresh projects."
    )
  end)
end

return {
  {
    "coffebar/neovim-project",

    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
      "Shatur/neovim-session-manager",
    },

    lazy = false,
    priority = 100,

    opts = {
      projects = get_projects(),

      -- Do not restore the last project automatically
      last_session_on_startup = false,
      dashboard_mode = true,

      picker = {
        type = "telescope",
      },
    },

    keys = {
      -- Discover projects
      {
        "<leader>pp",
        "<cmd>NeovimProjectDiscover<cr>",
        desc = "Discover projects",
      },

      -- Project history
      {
        "<leader>ph",
        "<cmd>NeovimProjectHistory<cr>",
        desc = "Project history",
      },

      -- Restore last project
      {
        "<leader>pl",
        "<cmd>NeovimProjectLoadRecent<cr>",
        desc = "Load recent project",
      },

      -- Add current working directory
      {
        "<leader>pa",
        function()
          add_project(vim.fn.getcwd())
        end,
        desc = "Add current project",
      },

      -- Add project by directory path
      {
        "<leader>pA",
        function()
          vim.ui.input({
            prompt = "Project directory: ",
            default = vim.fn.getcwd(),
            completion = "dir",
          }, function(path)
            if path and path ~= "" then
              add_project(path)
            end
          end)
        end,
        desc = "Add project by path",
      },

      -- Remove registered project
      {
        "<leader>pr",
        remove_project,
        desc = "Remove project",
      },

      -- Open persistent project list
      {
        "<leader>pe",
        function()
          vim.cmd("edit " .. vim.fn.fnameescape(project_file))
        end,
        desc = "Edit project list",
      },

      -- Display current project directory
      {
        "<leader>pc",
        function()
          vim.notify(vim.fn.getcwd(), vim.log.levels.INFO, {
            title = "Current project",
          })
        end,
        desc = "Current project directory",
      },
    },
  },
}
