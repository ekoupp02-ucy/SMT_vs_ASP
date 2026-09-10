%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarc(p2,t2,a7).
ptarc(p3,t4,a1).
ptarc(p4,t3,a6).
ptarc(p5,t0,a7).
ptarc(p6,t5,a7).
ptarc(p7,t6,a6).
ptarc(p8,t7,a6).
ptarc(p9,t8,a6).
ptarcb(p9,t8,a5,a7).
tparc(t0,p1,a7).
tparc(t1,p4,a6).
tparc(t2,p6,a7).
tparc(t3,p8,a6).
tparc(t4,p5,a1).
tparc(t5,p9,a7).
tparc(t6,p3,a6).
tparc(t7,p2,a6).
tparc(t8,p7,a6).
tparcb(t8,p7,a5,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p3,a1,0).
holdsbonds(p9,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
