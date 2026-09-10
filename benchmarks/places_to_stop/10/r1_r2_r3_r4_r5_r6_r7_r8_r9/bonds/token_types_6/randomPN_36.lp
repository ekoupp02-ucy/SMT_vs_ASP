%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t0,a0).
ptarc(p2,t2,a5).
ptarc(p3,t1,a1).
ptarc(p4,t4,a2).
ptarc(p4,t6,a2).
ptarc(p4,t7,a5).
ptarc(p4,t9,a2).
ptarc(p5,t2,a2).
ptarc(p5,t10,a2).
ptarc(p6,t5,a1).
ptarcb(p6,t5,a1,a5).
ptarc(p7,t3,a0).
ptarc(p8,t8,a2).
ptarc(p9,t11,a5).
tparc(t0,p1,a0).
tparc(t1,p6,a1).
tparc(t1,p4,a2).
tparc(t2,p9,a5).
tparc(t2,p8,a2).
tparc(t3,p2,a0).
tparc(t4,p4,a2).
tparc(t5,p3,a1).
tparcb(t5,p3,a1,a5).
tparc(t6,p7,a2).
tparc(t7,p4,a5).
tparc(t8,p1,a2).
tparc(t9,p7,a2).
tparc(t10,p9,a2).
tparc(t11,p5,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p2,a0,0).
holdsbonds(p6,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
