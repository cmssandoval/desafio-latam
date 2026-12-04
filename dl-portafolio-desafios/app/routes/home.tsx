import type { Route } from "./+types/home";
import { Welcome } from "../welcome/welcome";

export function meta({}: Route.MetaArgs) {
  return [
    { title: "Desafíos | Carlos Macías Sandoval" },
    { name: "description", content: "Explora los Desfíos de Carlos Macías Sandoval durante su estudio en Desafío Latam." },
  ];
}

export default function Home() {
  return <Welcome />;
}
