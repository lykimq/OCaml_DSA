open Ocaml_graphs
open Undirect_graph

let () =
  let open Undirect_graph in
  (* Create a graph with 5 vertices *)
  let g = create 5 in
  (* Add edges to the graph
            0
           /\
          1  4
          \  /
           2
           |
           3
  *)
  add_edge g (0, 1);
  add_edge g (0, 4);
  add_edge g (1, 2);
  add_edge g (1, 3);
  add_edge g (2, 4);

  (* Print all vertices in the graph *)
  Printf.printf "Vertices in the graph: %s\n"
    (String.concat ", " (List.map string_of_int (vertices g)));

  (* Print neighbors of vertex 1 *)
  Printf.printf "Neighbors of vertex 1: %s\n"
    (String.concat ", " (List.map string_of_int (neighbors g 1)));

  (* Print neigbors of vertex 0 *)
  Printf.printf "Neighbors of vertex 0: %s\n"
    (String.concat ", " (List.map string_of_int (neighbors g 0)));

  (* Traversals print through a formatter *)
  Format.printf "DFS from vertex 0: ";
  dfs g 0 Format.std_formatter;
  Format.printf "BFS from vertex 0: ";
  bfs g 0 Format.std_formatter;

  (* Try adding an edge with invalid vertices *)
  try
    Printf.printf "Neighbors of vertex 5: %s\n"
      (String.concat ", " (List.map string_of_int (neighbors g 5)))
  with Failure msg -> Printf.printf "Error: %s\n" msg

(* Weighted graph: 4 vertices, undirected edges 0-1 (4), 0-2 (1), 2-1 (2),
   1-3 (1), 2-3 (5) *)
let () =
  let open Weight_graph.Weight_graph in
  let g = create 4 in
  List.iter
    (fun (src, dest, weight) -> add_edge g { src; dest; weight } ~directed:false)
    [ (0, 1, 4); (0, 2, 1); (2, 1, 2); (1, 3, 1); (2, 3, 5) ];

  let dist = dijkstra g 0 in
  Array.iteri
    (fun v d -> Printf.printf "Shortest distance from 0 to %d: %d\n" v d)
    dist;

  let mst = kruskal g in
  Printf.printf "Minimum spanning tree edges: %s\n"
    (String.concat ", "
       (List.map
          (fun { src; dest; weight } ->
            Printf.sprintf "%d-%d (%d)" src dest weight)
          mst))
