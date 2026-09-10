%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t7,a2).
ptarc(p3,t6,a1).
ptarc(p4,t3,a2).
ptarc(p6,t5,a3).
ptarc(p7,t4,a2).
ptarc(p8,t2,a2).
ptarc(p9,t0,a2).
ptarcb(p9,t0,a3,a4).
tparcb(t0,p1,a3,a4).
tparcb(t0,p1,a2,a3).
tparc(t1,p3,a1).
tparc(t2,p4,a2).
tparc(t3,p2,a2).
tparc(t4,p5,a2).
tparc(t5,p7,a3).
tparc(t6,p8,a1).
tparc(t7,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a5,0).
holds(p2,a2,0).
holdsbonds(p9,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
