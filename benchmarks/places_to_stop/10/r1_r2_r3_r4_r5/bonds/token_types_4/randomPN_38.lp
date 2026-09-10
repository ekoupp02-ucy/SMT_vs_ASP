%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p0,t6,a2).
ptarc(p2,t3,a3).
ptarc(p4,t1,a1).
ptarc(p4,t1,a0).
ptarc(p4,t1,a2).
ptarc(p4,t1,a3).
ptarc(p6,t4,a0).
ptarcb(p6,t4,a0,a2).
ptarc(p7,t0,a2).
ptarc(p7,t0,a0).
ptarc(p7,t0,a1).
ptarc(p8,t5,a1).
ptarc(p9,t7,a3).
tparc(t0,p3,a1).
tparc(t0,p5,a2).
tparc(t0,p6,a0).
tparc(t1,p3,a0).
tparc(t1,p5,a2).
tparc(t1,p9,a1).
tparc(t1,p9,a3).
tparc(t2,p2,a3).
tparc(t3,p4,a3).
tparc(t4,p1,a0).
tparcb(t4,p1,a0,a2).
tparc(t5,p7,a1).
tparc(t6,p8,a2).
tparc(t7,p1,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p4,a1,0).
holdsbonds(p6,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
