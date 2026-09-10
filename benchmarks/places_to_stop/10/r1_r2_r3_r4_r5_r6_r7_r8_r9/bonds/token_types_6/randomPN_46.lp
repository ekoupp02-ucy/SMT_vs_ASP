%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p0,t8,a4).
ptarcb(p0,t8,a0,a5).
ptarc(p0,t9,a0).
ptarc(p2,t2,a3).
ptarc(p2,t5,a0).
ptarcb(p4,t0,a1,a3).
ptarc(p5,t4,a1).
ptarc(p6,t6,a3).
ptarc(p7,t10,a4).
ptarc(p8,t3,a1).
ptarc(p8,t3,a3).
ptarc(p8,t3,a5).
ptarc(p8,t3,a2).
ptarc(p9,t7,a3).
tparcb(t0,p1,a1,a3).
tparc(t1,p7,a4).
tparc(t2,p3,a3).
tparc(t3,p1,a1).
tparc(t3,p1,a2).
tparc(t3,p6,a3).
tparc(t3,p6,a5).
tparc(t4,p1,a1).
tparc(t5,p5,a0).
tparc(t6,p4,a3).
tparc(t7,p2,a3).
tparcb(t8,p1,a0,a5).
tparcb(t8,p1,a0,a4).
tparc(t9,p8,a0).
tparc(t10,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p8,a2,0).
holdsbonds(p0,a0,a5,0).
holdsbonds(p4,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
