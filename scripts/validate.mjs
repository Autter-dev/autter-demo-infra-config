import fs from "node:fs";
const required = [
  "Dockerfile",
  "docker-compose.yml",
  "k8s/deployment.yaml",
  "infra/main.tf",
];
for (const file of required) {
  if (!fs.existsSync(file)) throw new Error(`missing ${file}`);
}
console.log("infra sandbox structure ok");
