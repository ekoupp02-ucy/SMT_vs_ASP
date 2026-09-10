%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a2).
ptarc(p2,t5,a3).
ptarc(p3,t7,a0).
ptarc(p4,t0,a2).
ptarc(p5,t2,a3).
ptarc(p6,t3,a2).
ptarc(p7,t1,a0).
ptarc(p8,t4,a0).
ptarcb(p8,t4,a0,a2).
ptarc(p9,t8,a2).
tparc(t0,p1,a2).
tparc(t1,p3,a0).
tparc(t2,p2,a3).
tparc(t3,p4,a2).
tparc(t4,p5,a0).
tparcb(t4,p5,a0,a2).
tparc(t5,p6,a3).
tparc(t6,p9,a2).
tparc(t7,p8,a0).
tparc(t8,p7,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a3,0).
holdsbonds(p8,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
