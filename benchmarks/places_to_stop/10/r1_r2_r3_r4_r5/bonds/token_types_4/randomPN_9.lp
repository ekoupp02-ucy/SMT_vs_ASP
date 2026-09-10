%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a2).
ptarc(p0,t6,a2).
ptarc(p0,t7,a3).
ptarc(p3,t0,a1).
ptarc(p3,t0,a0).
ptarc(p4,t2,a0).
ptarcb(p4,t2,a2,a3).
ptarcb(p4,t4,a0,a1).
ptarc(p6,t5,a1).
ptarc(p7,t1,a0).
ptarc(p8,t0,a3).
ptarc(p8,t0,a2).
ptarc(p9,t8,a1).
tparcb(t0,p5,a2,a3).
tparc(t0,p9,a1).
tparc(t0,p1,a0).
tparc(t1,p4,a0).
tparc(t2,p3,a0).
tparcb(t2,p8,a2,a3).
tparc(t3,p4,a2).
tparcb(t4,p3,a0,a1).
tparc(t5,p2,a1).
tparc(t6,p7,a2).
tparc(t7,p4,a3).
tparc(t8,p6,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
