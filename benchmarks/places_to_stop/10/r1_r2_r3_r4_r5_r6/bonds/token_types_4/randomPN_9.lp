%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p2,t3,a3).
ptarc(p2,t6,a1).
ptarc(p3,t0,a3).
ptarc(p5,t8,a1).
ptarc(p6,t4,a3).
ptarc(p7,t7,a2).
ptarc(p8,t5,a1).
ptarc(p9,t1,a2).
ptarcb(p9,t1,a1,a3).
tparc(t0,p6,a3).
tparc(t1,p7,a2).
tparcb(t1,p7,a1,a3).
tparc(t2,p3,a3).
tparc(t3,p5,a3).
tparc(t4,p2,a3).
tparc(t5,p1,a1).
tparc(t6,p5,a1).
tparc(t7,p8,a2).
tparc(t8,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p7,a2,0).
holdsbonds(p9,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
