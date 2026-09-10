%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a3).
ptarc(p3,t2,a3).
ptarc(p3,t2,a2).
ptarc(p4,t3,a2).
ptarc(p5,t1,a2).
ptarcb(p6,t0,a2,a3).
ptarc(p8,t4,a3).
ptarc(p9,t6,a2).
tparcb(t0,p9,a2,a3).
tparc(t1,p4,a2).
tparc(t2,p6,a3).
tparc(t2,p2,a2).
tparc(t3,p3,a2).
tparc(t4,p5,a3).
tparc(t5,p8,a3).
tparc(t6,p7,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holdsbonds(p6,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
