%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a3).
ptarc(p2,t3,a2).
ptarc(p3,t5,a2).
ptarc(p4,t6,a2).
ptarc(p5,t4,a2).
ptarc(p6,t2,a3).
ptarcb(p6,t2,a1,a2).
ptarc(p7,t0,a1).
ptarc(p8,t1,a2).
ptarc(p9,t8,a1).
tparc(t0,p9,a1).
tparc(t1,p3,a2).
tparc(t2,p2,a3).
tparcb(t2,p2,a1,a2).
tparc(t3,p5,a2).
tparc(t4,p4,a2).
tparc(t5,p6,a2).
tparc(t6,p7,a2).
tparc(t7,p8,a3).
tparc(t8,p1,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holdsbonds(p6,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
