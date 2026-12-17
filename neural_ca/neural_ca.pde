// NEURAL CELLULAR AUTOMATA =================================

//Simulation config
float[] CONVOLUTION_LAYER = {
    0.68, -0.9, 0.68, 
    -0.9, -0.66, -0.9, 
    0.68, -0.9, 0.68
};

float activation(float x)
{
    return -1.0 / pow(2.0, (0.6 * pow(x, 2.0))) + 1.0;
}

// ==============================================

float[] frame;
float[] prevFrame;
int w, h;
int isSecondFrame = 0;

color white = color(255, 255, 255);
color black =  color(0, 0, 0);

void setup() {
    size(1000, 1000, JAVA2D); 
    //fullScreen();
    noSmooth();
    loadPixels();
   
    w = width;
    h = height;

    //Initialize arrays
    frame = new float[pixels.length];
    prevFrame = new float[pixels.length];
    
    for(int i = 0; i < pixels.length; i++){  

        float rand =  random(1);
        prevFrame[i] = rand;
        frame[i] = rand;
    }
}

void applyRules(int px, int py)
{
    float sum = 0;
    int k = 0;

    for(int nx = -1; nx <= 1; nx++) {
        for(int ny = -1; ny <= 1; ny++) {

            int x = (((px + nx) % w) + w) % w;  
            int y = (((py + ny) % h) + h) % h;
            int i = y * w + x;
            
            //Apply convolution
            sum += prevFrame[i] * CONVOLUTION_LAYER[k];
            k++;
        }
    }

    //Apply activation
    int i = py * w + px;
    frame[i] = activation(sum);
}

void draw()
{    
    //Apply rules
    for(int x = 0; x < w; x++) {
        for(int y = 0; y < h; y++) {
            applyRules(x, y);
        }
    }

    //Draw pixels

    if(isSecondFrame == 1)
    {
        for(int i = 0; i < pixels.length; i++) {

            int val = int(frame[i] * 255);
            pixels[i] = color(val, val, val);
        }
        updatePixels();
        isSecondFrame = 0;
    }
    else
    {
        isSecondFrame = 1;
    }

    float[] tmp = frame;
    frame = prevFrame;
    prevFrame = tmp;
}
