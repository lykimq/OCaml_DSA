open Alcotest
open Bos
open Rresult

let run_cmd cmd =
  match OS.Cmd.run_out cmd |> OS.Cmd.out_string with
  | Ok (output, _) -> output
  | Error (`Msg e) -> failwith ("Command failed: " ^ e)

let test_greet () =
  let args = [ "input"; "Gwen" ] in
  let start_cmd = Bos.Cmd.(v "../bin/main.exe" %% of_list args) in
  let output = run_cmd start_cmd in
  check string "check output" "Hello, Gwen" output

let () =
  run "CLI Tests"
    [ ("Greeting Tests", [ test_case "greeting" `Quick test_greet ]) ]
