%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t5,a9).
ptarc(p4,t2,a1).
ptarc(p6,t4,a1).
ptarc(p7,t3,a9).
ptarc(p8,t6,a9).
ptarc(p9,t0,a7).
ptarc(p9,t0,a12).
ptarc(p9,t0,a6).
ptarcb(p9,t0,a10,a3).
tparc(t0,p1,a7).
tparc(t0,p1,a6).
tparc(t0,p5,a12).
tparcb(t0,p5,a10,a3).
tparc(t1,p4,a1).
tparc(t2,p6,a1).
tparc(t3,p2,a9).
tparc(t4,p7,a1).
tparc(t5,p8,a9).
tparc(t6,p9,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p2,a9,0).
holds(p9,a12,0).
holds(p9,a6,0).
holds(p9,a7,0).
holdsbonds(p9,a10,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
