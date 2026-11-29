import SceneKit
import UIKit

/// Soft HT SoftEmblemLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTZBlooms(on: root)
        addJTZStems(on: root)
        addJTZLeaves(on: root)
        addJTZBees(on: root)
        addJTZDew(on: root)
        addJTZGrass(on: root)
        addJTZButterfly(on: root)
        addJTZStone(on: root)
        addJTZSoil(on: root)
        addJTZCloth(on: root)
        addJTZBase(on: root)
        addJTZShadow(on: root)
        polishSoftEmblemLabelMossCrestMaterials(on: root)
    }

    private static func addJTZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTZStems(on root: SCNNode) {
        if root.childNode(withName: "htJTZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTZBees(on root: SCNNode) {
        if root.childNode(withName: "htJTZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTZDew(on root: SCNNode) {
        if root.childNode(withName: "htJTZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTZStone(on root: SCNNode) {
        if root.childNode(withName: "htJTZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTZBase(on root: SCNNode) {
        if root.childNode(withName: "htJTZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
