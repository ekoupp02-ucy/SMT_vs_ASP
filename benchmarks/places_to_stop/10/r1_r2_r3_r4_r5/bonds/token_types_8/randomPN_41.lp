%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a7).
ptarc(p3,t1,a1).
ptarc(p5,t2,a6).
ptarc(p6,t5,a2).
ptarc(p7,t0,a5).
ptarc(p7,t0,a1).
ptarc(p7,t0,a0).
ptarcb(p7,t0,a2,a6).
ptarc(p8,t6,a2).
ptarc(p9,t3,a6).
tparc(t0,p6,a0).
tparc(t0,p5,a5).
tparc(t0,p4,a1).
tparcb(t0,p4,a2,a6).
tparc(t1,p2,a1).
tparc(t2,p3,a6).
tparc(t3,p1,a6).
tparc(t4,p7,a7).
tparc(t5,p8,a2).
tparc(t6,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p3,a1,0).
holds(p7,a0,0).
holds(p7,a5,0).
holdsbonds(p7,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
