%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t4,a1).
ptarc(p2,t5,a2).
ptarc(p3,t0,a0).
ptarc(p4,t2,a1).
ptarc(p4,t7,a1).
ptarc(p4,t8,a1).
ptarc(p5,t2,a6).
ptarc(p6,t6,a1).
ptarcb(p7,t3,a1,a4).
ptarc(p8,t9,a1).
ptarc(p9,t10,a1).
tparc(t0,p1,a0).
tparc(t1,p6,a1).
tparcb(t2,p8,a1,a6).
tparcb(t3,p7,a1,a4).
tparc(t4,p6,a1).
tparc(t5,p5,a2).
tparc(t6,p2,a1).
tparc(t7,p1,a1).
tparc(t8,p9,a1).
tparc(t9,p3,a1).
tparc(t10,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p2,a2,0).
holds(p3,a0,0).
holds(p5,a6,0).
holdsbonds(p7,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
