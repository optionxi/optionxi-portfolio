FROM node:24-alpine AS deps
WORKDIR /optionxi-portfolio
COPY package.json package-lock.json* ./
RUN npm ci

FROM node:24-alpine AS builder
WORKDIR /optionxi-portfolio
COPY --from=deps /optionxi-portfolio/node_modules ./node_modules
COPY . .
ENV DOCKER_BUILD=true
RUN npm run build

FROM node:24-alpine AS runner
WORKDIR /optionxi-portfolio
ENV NODE_ENV=production
RUN addgroup -S nodejs && adduser -S nextjs -G nodejs
COPY --from=builder /optionxi-portfolio/public ./public
COPY --from=builder --chown=nextjs:nodejs /optionxi-portfolio/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /optionxi-portfolio/.next/static ./.next/static
USER nextjs
EXPOSE 3000
ENV PORT=3000 HOSTNAME=0.0.0.0
CMD ["node", "server.js"]
