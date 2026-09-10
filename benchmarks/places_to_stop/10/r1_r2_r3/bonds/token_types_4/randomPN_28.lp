%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a2).
ptarc(p2,t6,a0).
ptarc(p3,t2,a0).
ptarcb(p3,t2,a1,a3).
ptarc(p4,t3,a0).
ptarc(p5,t1,a2).
ptarc(p6,t0,a2).
ptarc(p7,t5,a1).
ptarc(p8,t7,a2).
ptarc(p9,t8,a2).
tparc(t0,p9,a2).
tparc(t1,p8,a2).
tparc(t2,p2,a0).
tparcb(t2,p2,a1,a3).
tparc(t3,p3,a0).
tparc(t4,p5,a2).
tparc(t5,p6,a1).
tparc(t6,p7,a0).
tparc(t7,p4,a2).
tparc(t8,p1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a0,0).
holdsbonds(p3,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
