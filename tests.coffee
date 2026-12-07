# This runs all the tests.
#
# run with:
# % nodeunit tests.coffee

modules = [
  'testhelpers'

  'version'

  'types/count'
  'types/text'
  'types/text-composable'
  'types/text-tp2'
  'types/text-api'
  'types/json'
  'types/json-api'

  'db'
  'doc'
  'model'
  'useragent'
  'events'
  'rest'
  'rest_base'
  'websocket'

  'microevent'

  'client'

  # These tests are currently flakey.
#  'integration'
]

exports[module] = require "./test/#{module}" for module in modules

# `websocket.attach` starts a heartbeat interval it never clears, which keeps
# the node.js process open after the tests complete. This exits the process
# shortly after the last test instead.
exports.cleanup = (test) ->
  test.done()
  setTimeout (-> process.exit(0)), 2000

