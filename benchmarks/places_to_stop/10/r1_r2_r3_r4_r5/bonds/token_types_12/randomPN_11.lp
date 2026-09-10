%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a7).
ptarc(p2,t3,a8).
ptarc(p3,t4,a2).
ptarcb(p3,t4,a5,a8).
ptarcb(p5,t0,a0,a3).
ptarc(p6,t1,a5).
ptarc(p7,t5,a8).
ptarc(p8,t1,a8).
ptarc(p9,t6,a3).
tparcb(t0,p1,a0,a3).
tparc(t1,p2,a5).
tparc(t1,p2,a8).
tparc(t2,p3,a7).
tparc(t3,p7,a8).
tparc(t4,p6,a2).
tparcb(t4,p6,a5,a8).
tparc(t5,p5,a8).
tparc(t6,p4,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p3,a2,0).
holdsbonds(p3,a5,a8,0).
holdsbonds(p5,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
