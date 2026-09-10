%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a5).
ptarc(p2,t6,a8).
ptarc(p3,t1,a7).
ptarc(p4,t3,a7).
ptarcb(p4,t3,a0,a1).
ptarc(p5,t0,a7).
ptarc(p6,t8,a7).
ptarc(p7,t4,a1).
ptarc(p8,t7,a5).
ptarc(p9,t5,a8).
tparc(t0,p1,a7).
tparc(t1,p4,a7).
tparc(t2,p8,a5).
tparc(t3,p6,a7).
tparcb(t3,p6,a0,a1).
tparc(t4,p5,a1).
tparc(t5,p2,a8).
tparc(t6,p7,a8).
tparc(t7,p3,a5).
tparc(t8,p9,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a8,0).
holds(p3,a7,0).
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
