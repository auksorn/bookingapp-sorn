import { PrismaClient } from "@prisma/client";
const prisma = new PrismaClient();

export default eventHandler(async (event) => {
  const method = event.method;

  switch (method) {
    case "GET": {
      const query = getQuery(event);
      if (query.id) {
        return prisma.registration.findUnique({
          where: {
            id: +query.id,
          },
        });
      }
      return prisma.registration.findMany();
    }
    case "POST": {
      const body = await readBody(event);
      return prisma.registration.create({
        data: body,
      });
    }
    default:
      return "unknown method.";
  }
});
