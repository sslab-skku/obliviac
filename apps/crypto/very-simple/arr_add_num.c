extern int out[10]={1,2,3,4,5,6,7,8,9,10};

int entry(int a){
    for (int i = 0; i < 10; i++) {
        out[i] += a;
    }
    return 0;
}