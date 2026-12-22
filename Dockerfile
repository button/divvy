FROM node:22.23.4

RUN mkdir /app
WORKDIR /app

COPY package.json yarn.lock /app/
RUN yarn install --frozen-lockfile
COPY . /app

ENV NODE_ENV development
EXPOSE 8321

CMD /bin/bash -c 'npm start 2>&1'
