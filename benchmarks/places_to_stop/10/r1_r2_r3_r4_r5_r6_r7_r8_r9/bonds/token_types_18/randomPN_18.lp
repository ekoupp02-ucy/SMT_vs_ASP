%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a2).
ptarc(p2,t4,a1).
ptarc(p3,t7,a11).
ptarc(p4,t0,a11).
ptarc(p5,t3,a11).
ptarc(p6,t1,a13).
ptarcb(p6,t1,a0,a2).
ptarc(p7,t5,a1).
ptarc(p8,t6,a17).
ptarc(p9,t2,a17).
tparc(t0,p3,a11).
tparcb(t1,p5,a0,a2).
tparc(t1,p1,a13).
tparc(t2,p8,a17).
tparcb(t3,p4,a11,a2).
tparc(t4,p7,a1).
tparc(t5,p6,a1).
tparc(t6,p2,a17).
tparc(t7,p9,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a16,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a1,0).
holds(p3,a11,0).
holds(p6,a13,0).
holds(p8,a17,0).
holdsbonds(p6,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
