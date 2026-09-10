%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a2).
ptarc(p2,t8,a0).
ptarc(p3,t2,a0).
ptarc(p4,t0,a0).
ptarc(p5,t3,a0).
ptarc(p6,t5,a2).
ptarc(p7,t6,a0).
ptarcb(p7,t6,a2,a3).
ptarc(p8,t7,a0).
ptarc(p9,t1,a3).
tparc(t0,p3,a0).
tparc(t1,p1,a3).
tparc(t2,p2,a0).
tparc(t3,p8,a0).
tparc(t4,p5,a2).
tparc(t5,p7,a2).
tparc(t6,p4,a0).
tparcb(t6,p4,a2,a3).
tparc(t7,p6,a0).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a0,0).
holdsbonds(p7,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
