%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t2,a8).
ptarc(p3,t0,a0).
ptarc(p4,t3,a0).
ptarc(p5,t4,a0).
ptarc(p6,t5,a7).
ptarcb(p6,t5,a6,a8).
ptarc(p7,t6,a5).
ptarc(p8,t7,a0).
ptarc(p9,t8,a5).
tparc(t0,p8,a0).
tparc(t1,p4,a0).
tparc(t2,p6,a8).
tparc(t3,p5,a0).
tparc(t4,p2,a0).
tparc(t5,p3,a7).
tparcb(t5,p3,a6,a8).
tparc(t6,p9,a5).
tparc(t7,p7,a0).
tparc(t8,p1,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a9,0).
holds(p6,a7,0).
holds(p7,a5,0).
holdsbonds(p6,a6,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
