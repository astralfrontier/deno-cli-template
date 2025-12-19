import { program } from "commander";
import log from "./log.ts";

program
  .name("deno-cli-template")
  .description("A command line interface (CLI) tool to do stuff")
  .version("1.0.0")

// TODO: add your commands here

program
  .command('example')
  .option("-v, --value <value>", "Show a value on output")
  .action((options) => {
    log.info({options}, "Got options")
  })

program.parse();