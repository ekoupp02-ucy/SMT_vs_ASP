%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a1).
ptarc(p3,t1,a4).
ptarc(p4,t2,a5).
ptarc(p4,t2,a4).
ptarc(p4,t2,a2).
ptarc(p5,t3,a4).
ptarc(p6,t3,a5).
ptarc(p7,t0,a0).
ptarcb(p7,t0,a2,a4).
ptarc(p8,t5,a2).
ptarc(p9,t6,a1).
tparc(t0,p1,a0).
tparcb(t0,p1,a2,a4).
tparc(t1,p4,a4).
tparc(t2,p8,a2).
tparcb(t2,p6,a4,a5).
tparc(t3,p2,a5).
tparc(t3,p2,a4).
tparc(t4,p9,a1).
tparc(t5,p5,a2).
tparc(t6,p7,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p4,a5,0).
holds(p7,a0,0).
holdsbonds(p7,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
