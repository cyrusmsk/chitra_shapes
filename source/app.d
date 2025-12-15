import core.math : sqrt, fabs;
import std.stdio : writeln;
import std.conv : to;

import chitra;

int STEP_SIZE = 4;
int INTERNAL_TRIANGLE_SIZE = 10;
int INTERNAL_SQUARE_SIZE = 10;

float vectorLength(float a1, float a2, float b1, float b2)
{
    return sqrt((a1 - b1) ^^ 2 + (a2 - b2) ^^ 2);
}

void drawTriangle(ref Chitra ctx, float x1, float y1, float x2, float y2, float x3, float y3)
{
    with (ctx)
    {
        line(x1, y1, x2, y2);
        line(x2, y2, x3, y3);
        line(x3, y3, x1, y1);
        float x4 = 0.0, y4 = 0.0;

        if (x3 < x2)
            x4 = x3 + sqrt(((STEP_SIZE ^^ 2) * (x2 - x3) ^^ 2) / ((x2 - x3) ^^ 2 + (y2 - y3) ^^ 2));
        else
            x4 = x3 - sqrt(((STEP_SIZE ^^ 2) * (x2 - x3) ^^ 2) / ((x2 - x3) ^^ 2 + (y2 - y3) ^^ 2));
        y4 = y3 + (x4 - x3) * (y2 - y3) / (x2 - x3);
        auto diff = vectorLength(x1, y1, x4, y4);
        if (diff > INTERNAL_TRIANGLE_SIZE)
            drawTriangle(ctx, x4, y4, x1, y1, x2, y2);
    }
}

void drawSquare(ref Chitra ctx, float x1, float y1, float x2, float y2, float x3, float y3, float x4, float y4)
{
    with (ctx)
    {
        line(x1, y1, x3, y3);
        line(x2, y2, x3, y3);
        line(x2, y2, x4, y4);
        line(x4, y4, x1, y1);

        float x1s = 0.0, y1s = 0.0;
        float x2s = 0.0, y2s = 0.0;
        float x3s = 0.0, y3s = 0.0;
        float x4s = 0.0, y4s = 0.0;

        // x1 -> x1, x2 -> x2, x3 -> x3, x4 -> x4
        if (x3 < x2)
            x3s = x3 + sqrt(((STEP_SIZE ^^ 2) * (x2 - x3) ^^ 2) / ((x2 - x3) ^^ 2 + (y2 - y3) ^^ 2));
        else
            x3s = x3 - sqrt(((STEP_SIZE ^^ 2) * (x2 - x3) ^^ 2) / ((x2 - x3) ^^ 2 + (y2 - y3) ^^ 2));

        if (x2 != x3)
            y3s = y3 + (x3s - x3) * (y2 - y3) / (x2 - x3);
        else
            y3s = y3 + STEP_SIZE * (y2 - y3) / fabs(y2 - y3);

        // x1 -> x3, x2 -> x4, x3 -> x2, x4 -> x1
        if (x2 < x4)
            x2s = x2 + sqrt(((STEP_SIZE ^^ 2) * (x4 - x2) ^^ 2) / ((x4 - x2) ^^ 2 + (y4 - y2) ^^ 2));
        else
            x2s = x2 - sqrt(((STEP_SIZE ^^ 2) * (x4 - x2) ^^ 2) / ((x4 - x2) ^^ 2 + (y4 - y2) ^^ 2));

        if (x4 != x2)
            y2s = y2 + (x2s - x2) * (y4 - y2) / (x4 - x2);
        else
            y2s = y2 + STEP_SIZE * (y4 - y2) / fabs(y4 - y2);

        // x1 -> x2, x2 -> x1, x3 -> x4, x4 -> x3
        if (x4 < x1)
            x4s = x4 + sqrt(((STEP_SIZE ^^ 2) * (x1 - x4) ^^ 2) / ((x1 - x4) ^^ 2 + (y1 - y4) ^^ 2));
        else
            x4s = x4 - sqrt(((STEP_SIZE ^^ 2) * (x1 - x4) ^^ 2) / ((x1 - x4) ^^ 2 + (y1 - y4) ^^ 2));

        if (x1 != x4)
            y4s = y4 + (x4s - x4) * (y1 - y4) / (x1 - x4);
        else
            y4s = y4 + STEP_SIZE * (y1 - y4) / fabs(y1 - y4);

        // x1 -> x4, x2 -> x3, x3 -> x1, x4 -> x2
        if (x1 < x3)
            x1s = x1 + sqrt(((STEP_SIZE ^^ 2) * (x3 - x1) ^^ 2) / ((x3 - x1) ^^ 2 + (y3 - y1) ^^ 2));
        else
            x1s = x1 - sqrt(((STEP_SIZE ^^ 2) * (x3 - x1) ^^ 2) / ((x3 - x1) ^^ 2 + (y3 - y1) ^^ 2));

        if (x3 != x1)
            y1s = y1 + (x1s - x1) * (y3 - y1) / (x3 - x1);
        else
            y1s = y1 + STEP_SIZE * (y3 - y1) / fabs(y3 - y1);

        auto diff = vectorLength(x1, y1, x3s, y3s);
        if (diff > INTERNAL_SQUARE_SIZE)
            drawSquare(ctx, x1s, y1s, x2s, y2s, x3s, y3s, x4s, y4s);
    }
}

void main(string[] args)
{
    auto ctx = new Chitra(700);
    ctx.background(255);
    ctx.fill(150, 25, 255);

    if (args[1] == "triangle")
    {
        if (args.length == 4)
        {
            STEP_SIZE = to!int(args[2]);
            INTERNAL_TRIANGLE_SIZE = to!int(args[3]);
        }
        auto imageName = "triangle.png";
        drawTriangle(ctx, 50, 650, 300, 50, 600, 600);
        ctx.saveAs(imageName);
    }
    else if (args[1] == "square")
    {
        if (args.length == 4)
        {
            STEP_SIZE = to!int(args[2]);
            INTERNAL_SQUARE_SIZE = to!int(args[3]);
        }
        auto imageName = "square.png";
        drawSquare(ctx, 50, 600, 600, 50, 600, 600, 50, 50);
        ctx.saveAs(imageName);
    }
    else if (args[1] == "romb")
    {
        writeln("WIP romb");
    }
    else
    {
        writeln("This shape is not supported. Currently supported shapes:");
        writeln("\t- triangle");
        writeln("\t- square");
        writeln("\t- romb");
    }
}
