%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p0,t2,a2).
ptarc(p0,t2,a3).
ptarc(p0,t2,a0).
ptarc(p0,t6,a1).
ptarc(p2,t4,a1).
ptarc(p3,t3,a3).
ptarc(p4,t5,a2).
ptarc(p6,t7,a3).
ptarcb(p6,t7,a0,a1).
ptarcb(p7,t0,a1,a2).
ptarc(p8,t1,a3).
ptarc(p9,t8,a1).
tparcb(t0,p1,a1,a2).
tparc(t1,p1,a3).
tparc(t2,p4,a2).
tparc(t2,p1,a3).
tparcb(t2,p5,a0,a1).
tparc(t3,p9,a3).
tparc(t4,p9,a1).
tparc(t5,p3,a2).
tparc(t6,p1,a1).
tparc(t7,p8,a3).
tparcb(t7,p8,a0,a1).
tparc(t8,p2,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holdsbonds(p7,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
