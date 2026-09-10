%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a1).
ptarc(p2,t3,a11).
ptarc(p3,t2,a17).
ptarc(p4,t2,a7).
ptarc(p5,t0,a7).
ptarcb(p5,t0,a17,a8).
ptarc(p7,t5,a7).
ptarc(p8,t4,a6).
ptarc(p9,t1,a11).
tparcb(t0,p3,a17,a8).
tparc(t0,p4,a7).
tparc(t1,p2,a11).
tparc(t2,p6,a17).
tparc(t2,p7,a7).
tparc(t3,p5,a11).
tparc(t4,p1,a6).
tparc(t5,p8,a7).
tparc(t6,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a16,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a9,0).
holds(p2,a11,0).
holds(p4,a7,0).
holds(p8,a6,0).
holdsbonds(p5,a17,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
