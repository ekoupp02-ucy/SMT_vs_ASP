%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p2,t4,a3).
ptarcb(p2,t4,a1,a2).
ptarc(p3,t1,a2).
ptarc(p4,t8,a0).
ptarc(p5,t0,a0).
ptarc(p6,t5,a0).
ptarc(p7,t6,a0).
ptarc(p8,t7,a2).
ptarc(p9,t3,a1).
tparc(t0,p6,a0).
tparc(t1,p2,a2).
tparc(t2,p7,a0).
tparc(t3,p1,a1).
tparc(t4,p8,a3).
tparcb(t4,p8,a1,a2).
tparc(t5,p4,a0).
tparc(t6,p3,a0).
tparc(t7,p5,a2).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p2,a3,0).
holdsbonds(p2,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
