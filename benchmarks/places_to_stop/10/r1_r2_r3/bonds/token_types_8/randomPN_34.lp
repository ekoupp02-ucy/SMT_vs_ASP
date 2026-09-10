%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a7).
ptarc(p2,t1,a5).
ptarc(p3,t3,a7).
ptarc(p4,t4,a7).
ptarc(p5,t8,a7).
ptarc(p6,t7,a3).
ptarcb(p6,t7,a2,a7).
ptarc(p7,t0,a7).
ptarc(p8,t5,a2).
ptarc(p9,t6,a7).
tparc(t0,p6,a7).
tparc(t1,p1,a5).
tparc(t2,p3,a7).
tparc(t3,p4,a7).
tparc(t4,p5,a7).
tparc(t5,p2,a2).
tparc(t6,p7,a7).
tparc(t7,p8,a3).
tparcb(t7,p8,a2,a7).
tparc(t8,p9,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p2,a5,0).
holds(p6,a3,0).
holdsbonds(p6,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
