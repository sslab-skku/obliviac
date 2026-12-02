if [ -d "data" ]; then
    cp -r data data.out
    rm -rf data
fi

if [ -d "build" ]; then
    cp -r build data
fi