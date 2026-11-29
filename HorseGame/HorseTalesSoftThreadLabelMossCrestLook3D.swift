import SceneKit
import UIKit

/// Soft HT SoftThreadLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYXBlooms(on: root)
        addJYXStems(on: root)
        addJYXLeaves(on: root)
        addJYXBees(on: root)
        addJYXDew(on: root)
        addJYXGrass(on: root)
        addJYXButterfly(on: root)
        addJYXStone(on: root)
        addJYXSoil(on: root)
        addJYXCloth(on: root)
        addJYXBase(on: root)
        addJYXShadow(on: root)
        polishSoftThreadLabelMossCrestMaterials(on: root)
    }

    private static func addJYXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYXStems(on root: SCNNode) {
        if root.childNode(withName: "htJYXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYXBees(on root: SCNNode) {
        if root.childNode(withName: "htJYXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYXDew(on root: SCNNode) {
        if root.childNode(withName: "htJYXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYXStone(on root: SCNNode) {
        if root.childNode(withName: "htJYXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYXBase(on root: SCNNode) {
        if root.childNode(withName: "htJYXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
