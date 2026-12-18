local M = {}

function M.install_missing(ensure_installed)
	local registry = require("mason-registry")

	for _, name in ipairs(ensure_installed) do

		if registry.has_package(name) then
			local package = registry.get_package(name)
			if package ~= nil and not package:is_installed() then
				package:install()
			end
		else
			vim.notify("Can not install " .. name .. " package", vim.log.levels.WARN, { tittle = "Mason-Installer" })
		end

	end
end

return M
