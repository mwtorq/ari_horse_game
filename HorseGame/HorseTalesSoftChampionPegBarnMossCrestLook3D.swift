import SceneKit
import UIKit

/// Soft HT SoftChampionPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBSBlooms(on: root)
        addJBSStems(on: root)
        addJBSLeaves(on: root)
        addJBSBees(on: root)
        addJBSDew(on: root)
        addJBSGrass(on: root)
        addJBSButterfly(on: root)
        addJBSStone(on: root)
        addJBSSoil(on: root)
        addJBSCloth(on: root)
        addJBSBase(on: root)
        addJBSShadow(on: root)
        polishSoftChampionPegBarnMossCrestMaterials(on: root)
    }

    private static func addJBSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBSStems(on root: SCNNode) {
        if root.childNode(withName: "htJBSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBSBees(on root: SCNNode) {
        if root.childNode(withName: "htJBSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBSDew(on root: SCNNode) {
        if root.childNode(withName: "htJBSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBSStone(on root: SCNNode) {
        if root.childNode(withName: "htJBSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBSBase(on root: SCNNode) {
        if root.childNode(withName: "htJBSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
