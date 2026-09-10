%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p0,t7,a3).
ptarc(p2,t0,a2).
ptarcb(p2,t0,a2,a5).
ptarc(p3,t8,a5).
ptarc(p4,t5,a4).
ptarc(p5,t4,a3).
ptarc(p6,t9,a4).
ptarc(p7,t6,a2).
ptarc(p8,t2,a1).
ptarc(p9,t3,a5).
tparc(t0,p7,a2).
tparcb(t0,p7,a2,a5).
tparc(t1,p5,a3).
tparc(t2,p1,a1).
tparc(t3,p3,a5).
tparc(t4,p2,a3).
tparc(t5,p6,a4).
tparc(t6,p4,a2).
tparc(t7,p5,a3).
tparc(t8,p8,a5).
tparc(t9,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p4,a4,0).
holds(p8,a1,0).
holdsbonds(p2,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
