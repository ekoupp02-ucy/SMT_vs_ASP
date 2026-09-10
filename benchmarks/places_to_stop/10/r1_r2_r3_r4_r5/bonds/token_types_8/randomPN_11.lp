%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a5).
ptarc(p2,t1,a7).
ptarcb(p3,t0,a3,a7).
ptarc(p5,t3,a1).
ptarc(p6,t4,a6).
ptarc(p7,t2,a1).
ptarc(p7,t2,a2).
ptarc(p7,t2,a5).
ptarc(p8,t6,a7).
ptarc(p9,t7,a5).
tparcb(t0,p2,a3,a7).
tparc(t1,p8,a7).
tparc(t2,p5,a1).
tparc(t2,p9,a2).
tparc(t2,p9,a5).
tparc(t3,p3,a1).
tparc(t4,p1,a6).
tparc(t5,p7,a5).
tparc(t6,p6,a7).
tparc(t7,p4,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p5,a1,0).
holds(p6,a6,0).
holds(p7,a2,0).
holdsbonds(p3,a3,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
