npm run dev -- generate -i https://raw.githubusercontent.com/thzero/mavlink/dev/message_definitions/v1.0/rocket.xml -o ./src/generated/dialects/rocket
npm run build:bundle
rm -rf /mnt/d/programming/javascript/rocketWatcher/client/src/mavlink/dialects/rocket
mv -f ./dist/dialects/rocket /mnt/d/programming/javascript/rocketWatcher/client/src/mavlink/dialects
