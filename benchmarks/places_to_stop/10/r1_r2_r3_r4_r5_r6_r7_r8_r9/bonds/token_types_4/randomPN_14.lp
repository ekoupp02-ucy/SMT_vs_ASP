%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a3).
ptarc(p0,t0,a2).
ptarc(p0,t0,a0).
ptarc(p0,t0,a1).
ptarc(p0,t5,a0).
ptarc(p0,t9,a0).
ptarc(p2,t3,a0).
ptarc(p3,t10,a3).
ptarc(p4,t2,a0).
ptarc(p4,t6,a2).
ptarc(p5,t1,a1).
ptarc(p5,t1,a2).
ptarcb(p5,t1,a0,a3).
ptarc(p6,t7,a3).
ptarc(p7,t8,a0).
ptarc(p9,t4,a2).
tparc(t0,p1,a0).
tparc(t0,p1,a1).
tparc(t0,p3,a3).
tparc(t0,p8,a2).
tparc(t1,p1,a1).
tparc(t1,p8,a2).
tparcb(t1,p8,a0,a3).
tparc(t2,p2,a0).
tparc(t3,p2,a0).
tparc(t4,p4,a2).
tparc(t5,p7,a0).
tparc(t6,p2,a2).
tparc(t7,p5,a3).
tparc(t8,p6,a0).
tparc(t9,p5,a0).
tparc(t10,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holdsbonds(p5,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
