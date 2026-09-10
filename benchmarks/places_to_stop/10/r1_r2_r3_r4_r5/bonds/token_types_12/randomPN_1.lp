%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a5).
ptarc(p0,t7,a6).
ptarc(p2,t3,a8).
ptarc(p3,t0,a4).
ptarc(p4,t6,a7).
ptarc(p5,t5,a5).
ptarcb(p6,t1,a0,a6).
ptarc(p7,t4,a7).
ptarcb(p8,t8,a0,a6).
tparc(t0,p8,a4).
tparcb(t1,p9,a0,a6).
tparc(t2,p5,a5).
tparc(t3,p3,a8).
tparc(t4,p4,a7).
tparc(t5,p2,a5).
tparc(t6,p6,a7).
tparc(t7,p7,a6).
tparcb(t8,p9,a0,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a9,0).
holds(p2,a8,0).
holds(p3,a4,0).
holds(p4,a7,0).
holdsbonds(p6,a0,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
