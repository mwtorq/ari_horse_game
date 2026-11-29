import SceneKit
import UIKit

/// Soft HT SoftScrollTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJRBlooms(on: root)
        addJJRStems(on: root)
        addJJRLeaves(on: root)
        addJJRBees(on: root)
        addJJRDew(on: root)
        addJJRGrass(on: root)
        addJJRButterfly(on: root)
        addJJRStone(on: root)
        addJJRSoil(on: root)
        addJJRCloth(on: root)
        addJJRBase(on: root)
        addJJRShadow(on: root)
        polishSoftScrollTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJJRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJRStems(on root: SCNNode) {
        if root.childNode(withName: "htJJRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJRBees(on root: SCNNode) {
        if root.childNode(withName: "htJJRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJRDew(on root: SCNNode) {
        if root.childNode(withName: "htJJRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJRStone(on root: SCNNode) {
        if root.childNode(withName: "htJJRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJRBase(on root: SCNNode) {
        if root.childNode(withName: "htJJRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
