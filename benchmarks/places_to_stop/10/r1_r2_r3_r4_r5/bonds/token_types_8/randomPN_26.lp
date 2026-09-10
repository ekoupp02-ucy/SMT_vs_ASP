%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a5).
ptarc(p0,t7,a3).
ptarc(p2,t6,a5).
ptarc(p3,t0,a3).
ptarc(p3,t4,a5).
ptarc(p4,t3,a4).
ptarcb(p4,t3,a1,a5).
ptarc(p6,t9,a1).
ptarc(p7,t8,a5).
ptarc(p8,t1,a7).
ptarc(p9,t5,a5).
tparc(t0,p2,a3).
tparc(t1,p4,a7).
tparc(t2,p3,a5).
tparc(t3,p1,a4).
tparcb(t3,p6,a1,a5).
tparc(t4,p2,a5).
tparc(t5,p5,a5).
tparc(t6,p7,a5).
tparc(t7,p3,a3).
tparc(t8,p8,a5).
tparc(t9,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p4,a4,0).
holds(p8,a7,0).
holdsbonds(p4,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
