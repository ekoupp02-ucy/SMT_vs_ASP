%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a0).
ptarc(p2,t4,a1).
ptarc(p4,t1,a1).
ptarc(p5,t2,a0).
ptarcb(p5,t2,a2,a3).
ptarc(p6,t5,a2).
ptarc(p7,t3,a1).
ptarc(p8,t6,a0).
ptarc(p9,t0,a1).
ptarc(p9,t0,a2).
ptarc(p9,t0,a3).
ptarc(p9,t0,a0).
tparc(t0,p4,a1).
tparc(t0,p6,a2).
tparc(t0,p8,a3).
tparc(t0,p8,a0).
tparc(t1,p2,a1).
tparc(t2,p1,a0).
tparcb(t2,p1,a2,a3).
tparc(t3,p5,a1).
tparc(t4,p2,a1).
tparc(t5,p7,a2).
tparc(t6,p3,a0).
tparc(t7,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p2,a1,0).
holdsbonds(p5,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
