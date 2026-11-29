import SceneKit
import UIKit

/// Soft HT SoftAwardTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBBBlooms(on: root)
        addJBBStems(on: root)
        addJBBLeaves(on: root)
        addJBBBees(on: root)
        addJBBDew(on: root)
        addJBBGrass(on: root)
        addJBBButterfly(on: root)
        addJBBStone(on: root)
        addJBBSoil(on: root)
        addJBBCloth(on: root)
        addJBBBase(on: root)
        addJBBShadow(on: root)
        polishSoftAwardTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJBBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBBStems(on root: SCNNode) {
        if root.childNode(withName: "htJBBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBBBees(on root: SCNNode) {
        if root.childNode(withName: "htJBBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBBDew(on root: SCNNode) {
        if root.childNode(withName: "htJBBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBBStone(on root: SCNNode) {
        if root.childNode(withName: "htJBBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBBBase(on root: SCNNode) {
        if root.childNode(withName: "htJBBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
