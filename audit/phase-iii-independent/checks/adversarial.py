"""Exact negative controls for three tempting simplifications of the proof."""
from fractions import Fraction as F
from itertools import product

def mesh_edges(values):
    side = len(values)
    for j, k in product(range(side), repeat=2):
        value = values[j][k]
        yield value, values[j + 1][k] if j + 1 < side else 0
        yield value, values[j][k + 1] if k + 1 < side else 0
        if j == 0:
            yield 0, value
        if k == 0:
            yield 0, value

def costs(edges, t):
    flags = lambda x: int(t <= x)
    retained = lambda x: x*x if x < t else 0
    return (sum(abs(flags(a)-flags(b)) for a,b in edges),
            sum(abs(retained(a)-retained(b)) for a,b in edges))

def checkerboard():
    size, eps = 32, F(1, 2**16)
    data = [[F(3,2) + (-1)**(i+j)*eps for i in range(size)] for j in range(size)]
    edges = list(mesh_edges(data))
    variation = sum(abs(a-b) for a,b in edges)
    fixed, fixed_energy = costs(edges,F(3,2))
    assert fixed > variation and fixed_energy > 8*variation
    good, good_energy = costs(edges,F(2))
    assert good <= variation and good_energy <= 8*variation
    print(f"threshold 3/2: {fixed} crossed faces, original variation {variation}")
    print(f"threshold 2: {good} crossed faces, retained variation {good_energy}")
    # Endpoint convention with an exactly threshold-valued cell.
    assert costs([(F(3,2),F(1))],F(3,2)) == (1,1)

def upper_wall():
    L, cells_per_unit = 8,4
    def mask(i,j):
        return 0 <= i < L*cells_per_unit and 0 <= j < L*cells_per_unit
    def keep_grid_square(x,y):
        # Closed grid tile covers precisely this set of owned cell indices,
        # including those containing its upper and right sides.
        return all(mask(i,j)
                   for i in range(cells_per_unit*x,cells_per_unit*(x+1)+1)
                   for j in range(cells_per_unit*y,cells_per_unit*(y+1)+1))
    count = sum(keep_grid_square(i,j) for i,j in product(range(L),repeat=2))
    interior_edges = 0
    boundary_faces = 4*cells_per_unit*L
    loss = L*L-count
    assert loss == 2*L-1 and loss > interior_edges and loss <= 64*boundary_faces
    print(f"full mask on perfect grid: loss {loss}, interior crossings 0, exterior faces {boundary_faces}")
    # This arbitrary mask checks edited_waste, not the tilt-generated mask of that grid.

def phase_weights():
    # Disjoint axis-parallel squares centered at (1/2,1/2) and (3/2,2).
    # Recentered horizontal and vertical characters take these exact real values.
    z, v = (1,1),(1,-1)
    zv = tuple(a*b for a,b in zip(z,v))
    def moment(w, phase):
        return sum(a*b for a,b in zip(w,phase))
    equal = (F(1,2),F(1,2))
    wrong = 2*(1-abs(moment((0,1),z))) + 2*(1-abs(moment((1,0),v)))
    assert 1-abs(moment(equal,zv)) == 1 and wrong == 0
    # Include the empty window and missing mass.
    for a in range(9):
        for b in range(9-a):
            common = (F(a,8),F(b,8))
            assert 1-abs(moment(common,zv)) <= 2*(1-abs(moment(common,z))) + 2*(1-abs(moment(common,v)))
    print("mismatched populations: joint deficit 1, marginal bound 0")

if __name__ == "__main__":
    checkerboard()
    upper_wall()
    phase_weights()
