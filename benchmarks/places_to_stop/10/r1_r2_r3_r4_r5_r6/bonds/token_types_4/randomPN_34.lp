%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a1).
ptarc(p0,t0,a2).
ptarc(p0,t0,a0).
ptarc(p0,t1,a0).
ptarcb(p0,t1,a1,a3).
ptarc(p3,t2,a3).
ptarc(p3,t2,a1).
ptarc(p4,t3,a1).
ptarc(p4,t3,a2).
ptarc(p4,t3,a0).
ptarc(p6,t4,a3).
ptarc(p7,t5,a3).
ptarc(p8,t6,a1).
ptarc(p9,t7,a1).
tparcb(t0,p4,a1,a2).
tparc(t0,p1,a0).
tparc(t1,p1,a0).
tparcb(t1,p7,a1,a3).
tparc(t2,p5,a3).
tparc(t2,p8,a1).
tparc(t3,p5,a0).
tparcb(t3,p8,a1,a2).
tparc(t4,p3,a3).
tparc(t5,p6,a3).
tparc(t6,p9,a1).
tparc(t7,p2,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holdsbonds(p0,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
