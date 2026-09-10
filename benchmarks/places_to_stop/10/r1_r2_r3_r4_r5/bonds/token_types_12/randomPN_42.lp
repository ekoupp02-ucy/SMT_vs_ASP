%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a0).
ptarcb(p0,t7,a1,a6).
ptarc(p2,t2,a7).
ptarc(p3,t1,a2).
ptarc(p4,t3,a7).
ptarc(p5,t4,a3).
ptarc(p6,t5,a11).
ptarc(p7,t6,a2).
ptarc(p8,t0,a11).
ptarc(p9,t8,a3).
tparc(t0,p6,a11).
tparc(t1,p7,a2).
tparc(t2,p4,a7).
tparc(t3,p3,a7).
tparc(t4,p9,a3).
tparc(t5,p5,a11).
tparc(t6,p1,a2).
tparc(t7,p8,a0).
tparcb(t7,p8,a1,a6).
tparc(t8,p2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a7,0).
holds(p3,a2,0).
holds(p5,a3,0).
holds(p6,a11,0).
holdsbonds(p0,a1,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
