"""Exact gaps in a physical packing of alternating, independently rotated squares."""
from fractions import Fraction as F
from itertools import product

def cut(poly, axis, boundary, sign):
    result = []
    for start, end in zip(poly, poly[1:] + poly[:1]):
        left = sign * (start[axis] - boundary)
        right = sign * (end[axis] - boundary)
        if left >= 0:
            result.append(start)
        if left * right < 0:
            weight = left/(left-right)
            result.append(tuple(x + weight*(y-x) for x,y in zip(start,end)))
    return result

def area(poly):
    return abs(sum(x*v-y*u for (x,y),(u,v) in zip(poly,poly[1:]+poly[:1])))/F(2)

def local_void(tiles, L, center):
    x, y = center
    xmin, xmax = max(0,x-4), min(L,x+4)
    ymin, ymax = max(0,y-4), min(L,y+4)
    visible = 0
    for poly in tiles:
        for axis, edge, sign in [(0,xmin,1),(0,xmax,-1),(1,ymin,1),(1,ymax,-1)]:
            poly = cut(poly,axis,edge,sign)
        visible += area(poly)
    return (xmax-xmin)*(ymax-ymin)-visible

def packing_test(denominator):
    t = F(1,denominator)
    c, s = (1-t*t)/(1+t*t), 2*t/(1+t*t)
    assert c*c+s*s == 1
    b, m = c+s, 12
    center = lambda i,j: ((i+F(1,2))*b,(j+F(1,2))*b)
    tiles = []
    for i,j in product(range(m),repeat=2):
        x,y = center(i,j)
        v = (-1)**(i+j)*s
        poly = [(x+(c*u-v*w)/2,y+(v*u+c*w)/2) for u,w in [(-1,-1),(1,-1),(1,1),(-1,1)]]
        assert area(poly) == 1
        assert all(i*b<=X<=(i+1)*b and j*b<=Y<=(j+1)*b for X,Y in poly)
        tiles.append(poly)
    L = m*b
    pair_gap = local_void(tiles,L,center(5,5))
    wall_gap = local_void(tiles,L,center(0,0))
    # The local angle charges use fourth harmonics. Neighbors have opposite angles.
    pair_phase = 8*c*s*abs(c*c-s*s)
    wall_phase = 4*c*s
    A = 8*144*(2*(4*144+1))**2
    assert b <= 3 and b/2 <= F(5,2)
    assert 0 < pair_phase <= A*pair_gap
    assert 0 < wall_phase <= A*wall_gap
    assert max(pair_gap,wall_gap) <= 100*(b*b-1)
    print(f"t=1/{denominator}: exact pair phase/void {pair_phase/pair_gap}, wall phase/void {wall_phase/wall_gap}")

if __name__ == "__main__":
    for denominator in (16,128,1024):
        packing_test(denominator)
