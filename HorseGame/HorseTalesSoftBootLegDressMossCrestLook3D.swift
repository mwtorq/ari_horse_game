import SceneKit
import UIKit

/// Soft HT SoftBootLegDressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegDressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSRBlooms(on: root)
        addHSRStems(on: root)
        addHSRLeaves(on: root)
        addHSRBees(on: root)
        addHSRDew(on: root)
        addHSRGrass(on: root)
        addHSRButterfly(on: root)
        addHSRStone(on: root)
        addHSRSoil(on: root)
        addHSRCloth(on: root)
        addHSRBase(on: root)
        addHSRShadow(on: root)
        polishSoftBootLegDressMossCrestMaterials(on: root)
    }

    private static func addHSRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegDressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSRStems(on root: SCNNode) {
        if root.childNode(withName: "htHSRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegDressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegDressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSRBees(on root: SCNNode) {
        if root.childNode(withName: "htHSRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegDressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSRDew(on root: SCNNode) {
        if root.childNode(withName: "htHSRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegDressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegDressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegDressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSRStone(on root: SCNNode) {
        if root.childNode(withName: "htHSRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegDressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegDressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegDressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSRBase(on root: SCNNode) {
        if root.childNode(withName: "htHSRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegDressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegDressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegDressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
