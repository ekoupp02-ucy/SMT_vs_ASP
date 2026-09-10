%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t3,a0).
ptarc(p2,t0,a3).
ptarc(p3,t2,a0).
ptarc(p3,t7,a2).
ptarc(p4,t5,a3).
ptarc(p5,t4,a3).
ptarc(p5,t4,a0).
ptarcb(p5,t4,a1,a2).
ptarc(p6,t6,a2).
ptarc(p9,t8,a3).
tparc(t0,p4,a3).
tparc(t1,p6,a2).
tparc(t2,p2,a0).
tparc(t3,p6,a0).
tparcb(t4,p1,a1,a2).
tparc(t4,p7,a0).
tparc(t4,p9,a3).
tparc(t5,p5,a3).
tparc(t6,p3,a2).
tparc(t7,p2,a2).
tparc(t8,p8,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p2,a3,0).
holdsbonds(p5,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
