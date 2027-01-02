"""Turns single-sheet leaves face up (B1984, build 3766).

A leaf that is one sheet of faces is drawn from both sides, but the game lights it by the way its faces point: wound face
down, it is lit from below and comes out nearly black, as the sunflowers', brambles' and kelp's leaves did. Each leaf is
turned whole, by the side most of it lies on, so its shading stays smooth across it."""

# The materials WorldTown.cs draws from both sides.
SHEETS = {"m_kelp", "t_kelpblade", "m_kelpleaf", "m_seagrass", "t_dunegrass", "t_brambleleaf", "t_sunleaf", "t_bunchgrass", "t_fern",
          "t_ruingrass", "t_palmleaf", "t_datepalm", "t_palmdry", "t_willow", "t_woodfern"}


def leaves_up(bm, faces):
    """Flips every loose sheet among `faces` whose area faces down more than up. Stalks, and blades that stand
    straight up, are left alone.
    Returns how many leaves were turned."""
    bm.normal_update()
    left, turned = set(faces), 0
    while left:
        leaf, todo = [], [left.pop()]
        while todo:
            f = todo.pop()
            leaf.append(f)
            for e in f.edges:
                for g in e.link_faces:
                    if g in left:
                        left.discard(g)
                        todo.append(g)
        rim = sum(1 for f in leaf for e in f.edges if len(e.link_faces) == 1)
        area = sum(f.calc_area() for f in leaf)
        if rim >= 0.9 * len(leaf) and sum(f.normal.z * f.calc_area() for f in leaf) < -0.1 * area:
            for f in leaf:
                f.normal_flip()
            turned += 1
    bm.normal_update()
    return turned
