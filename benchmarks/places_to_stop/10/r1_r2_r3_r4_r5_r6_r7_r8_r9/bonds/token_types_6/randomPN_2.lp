%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t0,a2).
ptarc(p3,t2,a2).
ptarcb(p3,t2,a4,a5).
ptarc(p5,t0,a4).
ptarc(p6,t4,a0).
ptarc(p7,t3,a3).
ptarc(p8,t5,a4).
ptarc(p9,t6,a4).
tparc(t0,p8,a4).
tparc(t0,p4,a2).
tparc(t1,p3,a3).
tparc(t2,p2,a2).
tparcb(t2,p2,a4,a5).
tparc(t3,p1,a3).
tparc(t4,p7,a0).
tparc(t5,p6,a4).
tparc(t6,p5,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p2,a2,0).
holds(p6,a0,0).
holdsbonds(p3,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
