%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p0,t7,a1).
ptarcb(p2,t3,a2,a3).
ptarc(p2,t4,a3).
ptarc(p4,t1,a2).
ptarc(p4,t1,a1).
ptarc(p4,t1,a0).
ptarc(p4,t1,a3).
ptarc(p5,t5,a3).
ptarc(p6,t5,a1).
ptarc(p7,t6,a3).
ptarc(p9,t0,a0).
ptarc(p9,t0,a1).
ptarc(p9,t0,a2).
ptarc(p9,t0,a3).
tparc(t0,p1,a1).
tparc(t0,p1,a0).
tparc(t0,p5,a3).
tparc(t0,p6,a2).
tparc(t1,p6,a1).
tparc(t1,p1,a2).
tparcb(t1,p5,a0,a3).
tparc(t2,p2,a3).
tparcb(t3,p2,a2,a3).
tparc(t4,p4,a3).
tparc(t5,p7,a3).
tparc(t5,p7,a1).
tparc(t6,p3,a3).
tparc(t7,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p4,a0,0).
holdsbonds(p2,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
