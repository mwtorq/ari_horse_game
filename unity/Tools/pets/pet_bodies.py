"""The bodies the pets are made from (B1718): where each joint lies in the source model, and each breed's proportions.

Coordinates are the source model's own after load(): facing -Y, feet at z 0, 1 unit high; joints are (y, z), taken from side
views. Legs: F shoulder, elbow, wrist, paw; H hip, knee, hock, toe. "legs" overrides them per leg for a model caught in
mid stride (FL, FR, HL, HR; L is +X).
"""

SOURCES = {
    "corgi": dict(yaw=-90, sitfeet=.12, tris=8000, withers=0.60,
                  hips=(.50, .44), chest=(-.16, .47), neck=(-.27, .60), head=(-.40, .76), nose=(-.73, .70),
                  ear=((-.40, .86), (-.36, 1.0)), tail=((.68, .46), (.71, .42), (.73, .37), (.74, .32)),
                  F=((-.20, .40), (-.13, .22), (-.19, .09), (-.25, .03)), H=((.50, .40), (.42, .25), (.62, .13), (.57, .03))),
    "jack": dict(yaw=0, tris=8000, withers=0.71,
                 hips=(.42, .58), chest=(-.12, .58), neck=(-.24, .70), head=(-.38, .84), nose=(-.66, .84),
                 ear=((-.38, .94), (-.45, .85)), tail=((.53, .70), (.57, .83), (.51, .95), (.37, .99)),
                 F=((-.20, .50), (-.10, .33), (-.19, .11), (-.25, .04)), H=((.42, .54), (.35, .37), (.60, .20), (.58, .04))),
    "dane": dict(yaw=0, freetail=.04, tris=8000, withers=0.75,
                 hips=(.38, .67), chest=(-.13, .65), neck=(-.27, .75), head=(-.42, .88), nose=(-.65, .85),
                 ear=((-.42, .93), (-.43, 1.0)), tail=((.46, .72), (.51, .55), (.53, .38), (.64, .23)),
                 F=((-.21, .59), (-.18, .43), (-.25, .15), (-.31, .03)), H=((.38, .63), (.27, .46), (.53, .24), (.52, .04))),
    "bernese": dict(yaw=0, tris=9500, smooth=15, withers=0.80,
                    hips=(.42, .64), chest=(-.13, .64), neck=(-.28, .77), head=(-.42, .88), nose=(-.72, .86),
                    ear=((-.42, .93), (-.48, .76)), tail=((.58, .70), (.65, .55), (.68, .40), (.71, .20)),
                    F=((-.21, .57), (-.16, .38), (-.24, .14), (-.32, .03)), H=((.42, .60), (.32, .41), (.55, .20), (.47, .04))),
    "labrador": dict(yaw=0, tris=9000, withers=0.81,
                     hips=(.32, .65), chest=(-.33, .64), neck=(-.47, .76), head=(-.64, .87), nose=(-.97, .81),
                     ear=((-.66, .94), (-.72, .73)), tail=((.42, .70), (.60, .60), (.80, .57), (.97, .64)),
                     F=((-.42, .58), (-.35, .38), (-.42, .13), (-.52, .04)), H=((.33, .60), (.20, .42), (.46, .20), (.35, .04))),
    "puppy": dict(yaw=0, tris=6500, withers=0.76,
                  hips=(.30, .56), chest=(-.21, .57), neck=(-.31, .70), head=(-.44, .85), nose=(-.75, .90),
                  ear=((-.42, .93), (-.47, .76)), tail=((.38, .66), (.50, .62), (.63, .60), (.76, .58)),
                  F=((-.28, .50), (-.23, .33), (-.28, .13), (-.35, .04)), H=((.30, .54), (.18, .38), (.39, .20), (.33, .04))),
    "british": dict(yaw=0, tris=9000, withers=0.78, cat=True,
                    hips=(.30, .52), chest=(-.40, .56), neck=(-.56, .67), head=(-.70, .77), nose=(-1.0, .76),
                    ear=((-.80, .91), (-.83, 1.0)), tail=((.48, .46), (.66, .22), (.84, .12), (.98, .25)),
                    F=((-.50, .45), (-.45, .28), (-.58, .11), (-.68, .04)), H=((.30, .46), (.12, .28), (.28, .15), (.10, .04))),
    "shepherd": dict(yaw=-90, tris=9500, smooth=14, withers=0.80, neckup=(.26, .14, 0), lay=.42, sitfeet=.05, elbow=dict(FL=-1.2), shoulders=(.40, .54),
                     hips=(.42, .62), chest=(-.27, .64), neck=(-.42, .73), head=(-.58, .82), nose=(-.97, .69),
                     ear=((-.67, .87), (-.71, 1.0)), tail=((.58, .60), (.68, .48), (.80, .40), (.98, .37)),
                     F=((-.36, .54), (-.26, .36), (-.34, .13), (-.42, .04)), H=((.42, .58), (.30, .40), (.55, .20), (.46, .04)),
                     stride=dict(Ffwd=((-.36, .54), (-.45, .36), (-.68, .13), (-.80, .04)), Fback=((-.36, .54), (-.20, .37), (-.13, .13), (-.18, .04)),
                                 Hfwd=((.42, .58), (.29, .40), (.43, .17), (.22, .04)), Hback=((.42, .58), (.40, .37), (.70, .24), (.77, .07)))),
    "collie": dict(yaw=0, tris=9500, smooth=2, withers=0.80, collie=True, tall=.955, toes=dict(F=.75, H=.55), pitch=.06, ahead=-.05, neckup=(.38, .27, .16), taildown=(.55, .25, -.15),
                   hips=(.42, .62), chest=(-.53, .67), neck=(-.75, .80), head=(-.97, .83), nose=(-1.18, .67),
                   ear=((-.99, .93), (-1.03, .98)), tail=((.49, .75), (.73, .75), (.99, .76), (1.18, .77)),
                   F=((-.60, .53), (-.56, .38), (-.77, .21), (-.90, .05)), H=((.40, .58), (.44, .36), (.60, .28), (.62, .06)),
                   stride=dict(Ffwd=((-.60, .53, .10), (-.57, .38, .09), (-.79, .20, .04), (-.89, .07, .025)), Fback=((-.60, .53, -.12), (-.55, .38, -.12), (-.76, .22, -.085), (-.87, .05, -.065)),
                               Hfwd=((.40, .58, -.11), (.42, .37, -.12), (.55, .22, -.11), (.60, .04, -.10)), Hback=((.40, .58, .10), (.50, .37, .08), (.80, .25, .06), (.85, .12, .06)))),
    "yorkie": dict(yaw=0, tris=9000, smooth=30, withers=0.56, sitting=True, taildown=(.7, .2, 0),
                   hips=(.42, .32), chest=(-.06, .46), neck=(-.18, .57), head=(-.34, .71), nose=(-.66, .70),
                   ear=((-.33, .86), (-.33, .98)), tail=((.58, .20), (.62, .13), (.65, .08), (.68, .03)),
                   F=((-.20, .38), (-.12, .23), (-.23, .09), (-.31, .03)), H=((.42, .30), (.36, .20), (.47, .11), (.42, .03))),
}

# breed -> body, height at the withers (m) grown and young, proportions (bone group: (across, along or up, fore and aft) scale)
# groups: body, head, muzzle, ears, legs, tail; "young" adds to them for a puppy or kitten made from the grown body
PUP = dict(body=(1.0, .97, .86), head=(1.30, 1.28, 1.18), muzzle=(1.0, 1.0, .74), ears=(.9, .8, .9), legs=(1.25, .84, 1.2), tail=(1.0, .8, .8))
KIT = dict(body=(.94, .92, .80), head=(1.22, 1.22, 1.16), muzzle=(1.0, 1.0, .9), ears=(1.05, 1.05, 1.0), legs=(1.1, .92, 1.1), tail=(.85, .75, .75))
BREEDS = {
    "corgi": dict(body="corgi", tall=.29, young=.165),
    "shepherd": dict(body="shepherd", tall=.62, young=.29),
    "jackrussell": dict(body="jack", tall=.31, young=.165),
    "yorkie": dict(body="yorkie", tall=.21, young=.125),
    "greatdane": dict(body="dane", tall=.80, young=.37, puppy="puppy", shape_young=dict(legs=(1.08, 1.12, 1.05), ears=(.95, .9, .95))),
    "dalmatian": dict(body="labrador", tall=.57, young=.27, puppy="puppy",
                      shape=dict(body=(.86, .97, 1.0), head=(.90, .94, .98), legs=(.92, 1.05, .95), tail=(.75, .9, 1.0))),
    "bernese": dict(body="bernese", tall=.66, young=.30),
    "bordercollie": dict(body="collie", tall=.50, young=.24, shape=dict(body=(.92, .94, .80), legs=(.95, 1.24, .95), tail=(.9, .9, .85))),
    # cats: the British Shorthair's body, and a slim one reshaped from it
    "british": dict(body="british", tall=.25, young=.135),
    "slimcat": dict(body="british", tall=.25, young=.135,
                    shape=dict(body=(.66, .80, .96), head=(.80, .86, .92), muzzle=(.94, 1.0, 1.12), ears=(1.1, 1.25, 1.1), legs=(.72, 1.42, .82), tail=(.62, 1.0, 1.0))),
    "siamese": dict(body="british", tall=.25, young=.135,
                    shape=dict(body=(.58, .72, .98), head=(.70, .80, .92), muzzle=(.88, 1.0, 1.22), ears=(1.35, 1.55, 1.2), legs=(.62, 1.55, .76), tail=(.5, 1.0, 1.05))),
}
