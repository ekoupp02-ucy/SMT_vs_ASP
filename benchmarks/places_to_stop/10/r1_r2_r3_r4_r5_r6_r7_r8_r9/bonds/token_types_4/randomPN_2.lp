%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a3).
ptarc(p0,t9,a2).
ptarc(p2,t6,a1).
ptarc(p3,t1,a2).
ptarc(p4,t3,a2).
ptarc(p5,t2,a0).
ptarc(p6,t0,a2).
ptarcb(p6,t0,a1,a3).
ptarc(p7,t4,a0).
ptarc(p7,t7,a3).
ptarc(p8,t10,a0).
ptarc(p9,t8,a2).
tparcb(t0,p3,a1,a3).
tparcb(t0,p3,a1,a2).
tparc(t1,p4,a2).
tparc(t2,p8,a0).
tparc(t3,p5,a2).
tparc(t4,p6,a0).
tparc(t5,p7,a3).
tparc(t6,p6,a1).
tparc(t7,p7,a3).
tparc(t8,p2,a2).
tparc(t9,p4,a2).
tparc(t10,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p5,a0,0).
holdsbonds(p6,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
