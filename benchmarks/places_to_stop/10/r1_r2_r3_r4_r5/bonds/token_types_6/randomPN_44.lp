%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p5,t4,a1).
ptarc(p6,t2,a0).
ptarc(p7,t0,a4).
ptarc(p7,t0,a0).
ptarc(p7,t0,a1).
ptarc(p7,t0,a2).
ptarc(p7,t0,a5).
ptarc(p7,t0,a3).
ptarc(p8,t3,a2).
ptarc(p9,t5,a1).
ptarcb(p9,t5,a1,a5).
tparc(t0,p2,a5).
tparc(t0,p3,a4).
tparc(t0,p4,a3).
tparc(t0,p4,a2).
tparc(t0,p6,a1).
tparc(t0,p6,a0).
tparc(t1,p9,a1).
tparc(t2,p1,a0).
tparc(t3,p7,a2).
tparc(t4,p8,a1).
tparc(t5,p5,a1).
tparcb(t5,p5,a1,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p6,a0,0).
holds(p7,a2,0).
holds(p7,a3,0).
holds(p7,a4,0).
holdsbonds(p9,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
