%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarc(p2,t6,a2).
ptarc(p4,t0,a3).
ptarc(p5,t1,a2).
ptarcb(p5,t1,a0,a3).
ptarc(p5,t5,a3).
ptarcb(p5,t5,a0,a1).
ptarc(p6,t2,a2).
ptarc(p7,t3,a3).
ptarc(p8,t7,a3).
ptarc(p9,t8,a3).
tparc(t0,p9,a3).
tparcb(t1,p1,a0,a3).
tparc(t1,p3,a2).
tparc(t2,p4,a2).
tparc(t3,p5,a3).
tparc(t4,p8,a3).
tparc(t5,p3,a3).
tparcb(t5,p3,a0,a1).
tparc(t6,p7,a2).
tparc(t7,p6,a3).
tparc(t8,p2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a2,0).
holdsbonds(p5,a0,a1,0).
holdsbonds(p5,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
