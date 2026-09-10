%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarc(p2,t6,a3).
ptarc(p3,t0,a1).
ptarc(p4,t3,a3).
ptarc(p5,t7,a3).
ptarc(p6,t5,a1).
ptarcb(p6,t5,a2,a3).
ptarc(p7,t2,a3).
ptarc(p8,t1,a3).
ptarc(p9,t8,a3).
tparc(t0,p6,a1).
tparc(t1,p4,a3).
tparc(t2,p3,a3).
tparc(t3,p2,a3).
tparc(t4,p9,a3).
tparc(t5,p1,a1).
tparcb(t5,p1,a2,a3).
tparc(t6,p7,a3).
tparc(t7,p8,a3).
tparc(t8,p5,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p3,a1,0).
holdsbonds(p6,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
