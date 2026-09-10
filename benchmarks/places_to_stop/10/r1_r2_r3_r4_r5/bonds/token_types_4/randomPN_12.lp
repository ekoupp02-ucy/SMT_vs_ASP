%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p0,t3,a3).
ptarcb(p0,t3,a0,a1).
ptarc(p0,t4,a0).
ptarc(p2,t0,a0).
ptarc(p2,t0,a2).
ptarc(p2,t0,a1).
ptarc(p2,t0,a3).
ptarc(p2,t6,a1).
ptarc(p3,t1,a1).
ptarc(p5,t5,a0).
ptarc(p5,t5,a3).
ptarc(p5,t5,a2).
ptarc(p6,t7,a3).
ptarc(p7,t8,a0).
ptarc(p8,t9,a1).
ptarc(p9,t10,a3).
tparcb(t0,p6,a2,a3).
tparc(t0,p1,a0).
tparc(t0,p1,a1).
tparc(t1,p8,a1).
tparc(t2,p8,a2).
tparc(t3,p8,a3).
tparcb(t3,p8,a0,a1).
tparc(t4,p7,a0).
tparc(t5,p6,a2).
tparcb(t5,p1,a0,a3).
tparc(t6,p5,a1).
tparc(t7,p9,a3).
tparc(t8,p3,a0).
tparc(t9,p2,a1).
tparc(t10,p4,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
