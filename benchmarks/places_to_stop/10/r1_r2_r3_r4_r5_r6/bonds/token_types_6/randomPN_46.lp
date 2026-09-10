%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p2,t7,a0).
ptarc(p3,t0,a1).
ptarc(p3,t4,a0).
ptarc(p3,t6,a3).
ptarc(p4,t3,a3).
ptarc(p7,t8,a3).
ptarc(p8,t1,a2).
ptarc(p8,t1,a0).
ptarc(p8,t1,a5).
ptarcb(p8,t1,a1,a4).
ptarc(p9,t5,a3).
tparc(t0,p2,a1).
tparc(t1,p6,a0).
tparcb(t1,p1,a1,a4).
tparcb(t1,p1,a2,a5).
tparc(t2,p4,a3).
tparc(t3,p7,a3).
tparc(t4,p2,a0).
tparc(t5,p3,a3).
tparc(t6,p3,a3).
tparc(t7,p8,a0).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p2,a0,0).
holds(p8,a2,0).
holds(p8,a5,0).
holdsbonds(p8,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
