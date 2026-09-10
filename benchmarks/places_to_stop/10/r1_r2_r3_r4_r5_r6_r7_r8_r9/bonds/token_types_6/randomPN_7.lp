%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a3).
ptarcb(p0,t5,a0,a2).
ptarc(p4,t3,a1).
ptarc(p5,t2,a5).
ptarc(p6,t0,a4).
ptarc(p6,t0,a5).
ptarc(p6,t0,a1).
ptarcb(p6,t0,a0,a2).
ptarc(p7,t1,a2).
ptarc(p8,t4,a0).
tparcb(t0,p2,a1,a3).
tparc(t0,p5,a4).
tparc(t0,p5,a5).
tparcb(t0,p9,a0,a2).
tparc(t1,p1,a2).
tparc(t2,p3,a5).
tparc(t3,p7,a1).
tparc(t4,p4,a0).
tparcb(t5,p6,a0,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p4,a1,0).
holds(p5,a5,0).
holds(p6,a4,0).
holdsbonds(p0,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
