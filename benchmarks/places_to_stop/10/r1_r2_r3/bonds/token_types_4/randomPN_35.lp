%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a2).
ptarcb(p0,t6,a0,a3).
ptarc(p2,t0,a0).
ptarc(p3,t2,a1).
ptarc(p4,t3,a0).
ptarc(p5,t4,a1).
ptarc(p6,t7,a0).
ptarc(p7,t8,a2).
ptarc(p8,t5,a2).
ptarc(p9,t1,a1).
tparc(t0,p6,a0).
tparc(t1,p3,a1).
tparc(t2,p5,a1).
tparc(t3,p2,a0).
tparc(t4,p4,a1).
tparc(t5,p1,a2).
tparc(t6,p7,a2).
tparcb(t6,p7,a0,a3).
tparc(t7,p8,a0).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p3,a1,0).
holdsbonds(p0,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
