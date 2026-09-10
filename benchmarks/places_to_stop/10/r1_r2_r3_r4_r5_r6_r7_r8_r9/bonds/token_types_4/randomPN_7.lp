%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a3).
ptarc(p0,t0,a2).
ptarc(p0,t0,a1).
ptarc(p0,t0,a0).
ptarc(p0,t3,a0).
ptarc(p2,t2,a1).
ptarc(p3,t4,a1).
ptarcb(p3,t5,a1,a2).
ptarc(p4,t1,a1).
ptarc(p4,t1,a3).
ptarc(p4,t1,a2).
ptarc(p4,t1,a0).
ptarc(p7,t6,a0).
ptarc(p8,t7,a0).
ptarc(p9,t3,a1).
tparc(t0,p2,a3).
tparc(t0,p6,a2).
tparc(t0,p6,a1).
tparc(t0,p7,a0).
tparcb(t1,p1,a2,a3).
tparc(t1,p2,a0).
tparc(t1,p2,a1).
tparc(t2,p2,a1).
tparcb(t3,p3,a0,a1).
tparc(t4,p3,a1).
tparcb(t5,p9,a1,a2).
tparc(t6,p5,a0).
tparc(t7,p1,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holdsbonds(p3,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
