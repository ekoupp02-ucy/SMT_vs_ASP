%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a11).
ptarc(p2,t0,a7).
ptarc(p3,t0,a6).
ptarc(p4,t2,a4).
ptarc(p5,t3,a1).
ptarc(p6,t4,a3).
ptarcb(p6,t4,a10,a2).
ptarc(p8,t6,a11).
ptarc(p9,t1,a4).
ptarc(p9,t1,a1).
ptarc(p9,t1,a6).
ptarc(p9,t1,a3).
tparcb(t0,p6,a6,a7).
tparc(t1,p3,a6).
tparc(t1,p3,a4).
tparc(t1,p5,a1).
tparc(t1,p5,a3).
tparc(t2,p2,a4).
tparc(t3,p4,a1).
tparc(t4,p1,a3).
tparcb(t4,p1,a10,a2).
tparc(t5,p8,a11).
tparc(t6,p9,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a7,0).
holds(p3,a6,0).
holds(p4,a4,0).
holds(p5,a1,0).
holds(p6,a3,0).
holdsbonds(p6,a10,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
