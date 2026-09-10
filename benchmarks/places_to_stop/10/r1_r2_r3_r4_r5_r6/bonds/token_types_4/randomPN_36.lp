%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p3,t2,a3).
ptarc(p3,t2,a0).
ptarc(p3,t2,a1).
ptarc(p3,t2,a2).
ptarc(p3,t7,a3).
ptarc(p4,t3,a2).
ptarc(p4,t5,a3).
ptarc(p6,t4,a3).
ptarc(p8,t0,a0).
ptarc(p8,t0,a2).
ptarc(p8,t0,a3).
ptarc(p8,t0,a1).
ptarcb(p9,t6,a0,a1).
tparc(t0,p1,a2).
tparc(t0,p2,a3).
tparc(t0,p2,a0).
tparc(t0,p7,a1).
tparc(t1,p4,a2).
tparcb(t2,p2,a1,a3).
tparc(t2,p7,a0).
tparc(t2,p1,a2).
tparc(t3,p3,a2).
tparc(t4,p4,a3).
tparc(t5,p6,a3).
tparcb(t6,p5,a0,a1).
tparc(t7,p8,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p3,a3,0).
holdsbonds(p9,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
