local ConfigService = require("api/ConfigService")

local daemon_task = ConfigService:new({
	delete = false,
	create = false
})

local config = daemon_task:section(
	"daemon_task", -- UCI config name
	"daemon_task"  -- UCI section type
)

config:make_primary()

local enabled = config:option("enabled")
	enabled.cfg_require = true
	function enabled:validate(value)
		return self.dt:is_bool(value)
	end

local deviceID = config:option("device_id")
local productID = config:option("product_id")
local secret = config:option("secret")


return daemon_task