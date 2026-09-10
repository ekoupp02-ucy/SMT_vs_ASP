%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a0).
ptarc(p0,t5,a0).
ptarcb(p2,t1,a0,a1).
ptarc(p4,t2,a1).
ptarc(p5,t6,a0).
ptarc(p6,t3,a1).
ptarc(p7,t0,a0).
ptarc(p8,t7,a0).
tparc(t0,p2,a0).
tparcb(t1,p9,a0,a1).
tparc(t2,p3,a1).
tparc(t3,p2,a1).
tparc(t4,p5,a0).
tparc(t5,p6,a0).
tparc(t6,p8,a0).
tparc(t7,p7,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
