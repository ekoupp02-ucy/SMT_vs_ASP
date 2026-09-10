%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p0,t2,a3).
ptarc(p2,t1,a3).
ptarc(p3,t1,a1).
ptarc(p5,t5,a3).
ptarc(p6,t3,a2).
ptarc(p7,t4,a1).
ptarcb(p7,t4,a2,a3).
ptarc(p8,t0,a2).
ptarc(p8,t0,a3).
ptarc(p8,t0,a1).
ptarc(p8,t0,a0).
ptarc(p9,t5,a2).
tparc(t0,p1,a2).
tparc(t0,p1,a0).
tparc(t0,p3,a1).
tparc(t0,p3,a3).
tparc(t1,p3,a1).
tparc(t1,p7,a3).
tparc(t2,p5,a3).
tparc(t2,p9,a2).
tparc(t3,p2,a2).
tparc(t4,p6,a1).
tparcb(t4,p6,a2,a3).
tparc(t5,p8,a2).
tparc(t5,p8,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p3,a1,0).
holds(p8,a0,0).
holdsbonds(p7,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
