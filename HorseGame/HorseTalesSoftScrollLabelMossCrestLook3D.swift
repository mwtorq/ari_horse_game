import SceneKit
import UIKit

/// Soft HT SoftScrollLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIXBlooms(on: root)
        addJIXStems(on: root)
        addJIXLeaves(on: root)
        addJIXBees(on: root)
        addJIXDew(on: root)
        addJIXGrass(on: root)
        addJIXButterfly(on: root)
        addJIXStone(on: root)
        addJIXSoil(on: root)
        addJIXCloth(on: root)
        addJIXBase(on: root)
        addJIXShadow(on: root)
        polishSoftScrollLabelMossCrestMaterials(on: root)
    }

    private static func addJIXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIXStems(on root: SCNNode) {
        if root.childNode(withName: "htJIXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIXBees(on root: SCNNode) {
        if root.childNode(withName: "htJIXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIXDew(on root: SCNNode) {
        if root.childNode(withName: "htJIXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIXStone(on root: SCNNode) {
        if root.childNode(withName: "htJIXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIXBase(on root: SCNNode) {
        if root.childNode(withName: "htJIXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
