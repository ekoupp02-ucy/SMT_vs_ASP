%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarcb(p0,t2,a1,a2).
ptarc(p2,t0,a5).
ptarc(p2,t3,a5).
ptarc(p3,t1,a1).
ptarc(p4,t1,a2).
ptarc(p5,t6,a5).
ptarc(p5,t10,a1).
ptarc(p6,t4,a0).
ptarc(p6,t8,a5).
ptarc(p7,t7,a1).
ptarc(p8,t9,a2).
ptarc(p9,t5,a1).
tparc(t0,p5,a5).
tparcb(t1,p8,a1,a2).
tparc(t2,p4,a4).
tparcb(t2,p4,a1,a2).
tparc(t3,p8,a5).
tparc(t4,p1,a0).
tparc(t5,p5,a1).
tparc(t6,p6,a5).
tparc(t7,p3,a1).
tparc(t8,p6,a5).
tparc(t9,p2,a2).
tparc(t10,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p2,a5,0).
holds(p6,a0,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
