%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a2).
ptarc(p2,t4,a1).
ptarc(p3,t7,a2).
ptarc(p4,t5,a2).
ptarc(p5,t2,a1).
ptarcb(p5,t2,a1,a2).
ptarc(p6,t1,a2).
ptarc(p7,t6,a2).
ptarc(p8,t0,a0).
ptarc(p9,t8,a1).
tparc(t0,p1,a0).
tparc(t1,p7,a2).
tparc(t2,p9,a1).
tparcb(t2,p9,a1,a2).
tparc(t3,p4,a2).
tparc(t4,p5,a1).
tparc(t5,p6,a2).
tparc(t6,p2,a2).
tparc(t7,p8,a2).
tparc(t8,p3,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p8,a0,0).
holdsbonds(p5,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
