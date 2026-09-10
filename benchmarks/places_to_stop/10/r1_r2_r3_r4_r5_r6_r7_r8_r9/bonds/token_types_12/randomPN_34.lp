%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t4,a1).
ptarc(p3,t0,a7).
ptarc(p4,t3,a7).
ptarc(p5,t2,a7).
ptarc(p5,t6,a1).
ptarc(p6,t0,a6).
ptarcb(p6,t0,a4,a5).
ptarc(p7,t8,a5).
ptarc(p8,t1,a4).
ptarc(p8,t7,a5).
ptarc(p9,t5,a5).
tparcb(t0,p8,a4,a5).
tparcb(t0,p4,a6,a7).
tparc(t1,p6,a4).
tparc(t1,p7,a5).
tparc(t2,p4,a7).
tparc(t3,p3,a7).
tparc(t4,p5,a1).
tparc(t5,p2,a5).
tparc(t6,p5,a1).
tparc(t7,p8,a5).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a1,0).
holds(p3,a7,0).
holds(p6,a6,0).
holdsbonds(p6,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
