%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a2).
ptarc(p0,t7,a2).
ptarc(p3,t8,a2).
ptarc(p4,t2,a2).
ptarc(p5,t0,a1).
ptarcb(p5,t0,a2,a3).
ptarc(p6,t6,a3).
ptarc(p7,t5,a2).
ptarc(p8,t4,a2).
ptarc(p9,t1,a2).
tparcb(t0,p4,a2,a3).
tparc(t0,p6,a1).
tparc(t1,p1,a2).
tparc(t2,p3,a2).
tparc(t3,p7,a2).
tparc(t4,p2,a2).
tparc(t5,p5,a2).
tparc(t6,p8,a3).
tparc(t7,p7,a2).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p5,a1,0).
holdsbonds(p5,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
