%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a7).
ptarc(p2,t4,a5).
ptarc(p3,t7,a7).
ptarc(p4,t3,a2).
ptarcb(p4,t3,a1,a5).
ptarc(p5,t1,a0).
ptarc(p6,t0,a5).
ptarc(p7,t6,a4).
ptarc(p8,t5,a3).
ptarc(p9,t8,a0).
tparc(t0,p4,a5).
tparc(t1,p9,a0).
tparc(t2,p3,a7).
tparc(t3,p2,a2).
tparcb(t3,p2,a1,a5).
tparc(t4,p5,a5).
tparc(t5,p6,a3).
tparc(t6,p1,a4).
tparc(t7,p8,a7).
tparc(t8,p7,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a6,0).
holds(p0,a7,0).
holds(p4,a2,0).
holds(p5,a0,0).
holds(p7,a4,0).
holds(p8,a3,0).
holdsbonds(p4,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
