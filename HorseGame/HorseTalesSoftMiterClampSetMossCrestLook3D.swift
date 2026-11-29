import SceneKit
import UIKit

/// Soft HT SoftMiterClampSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMiterClampSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFRBlooms(on: root)
        addDFRStems(on: root)
        addDFRLeaves(on: root)
        addDFRBees(on: root)
        addDFRDew(on: root)
        addDFRGrass(on: root)
        addDFRButterfly(on: root)
        addDFRStone(on: root)
        addDFRSoil(on: root)
        addDFRCloth(on: root)
        addDFRBase(on: root)
        addDFRShadow(on: root)
        polishSoftMiterClampSetMossCrestMaterials(on: root)
    }

    private static func addDFRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMiterClampSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFRStems(on root: SCNNode) {
        if root.childNode(withName: "htDFRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMiterClampSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMiterClampSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFRBees(on root: SCNNode) {
        if root.childNode(withName: "htDFRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMiterClampSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFRDew(on root: SCNNode) {
        if root.childNode(withName: "htDFRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMiterClampSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMiterClampSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMiterClampSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFRStone(on root: SCNNode) {
        if root.childNode(withName: "htDFRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMiterClampSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMiterClampSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMiterClampSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFRBase(on root: SCNNode) {
        if root.childNode(withName: "htDFRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMiterClampSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFRShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMiterClampSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMiterClampSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
