import SceneKit
import UIKit

/// Soft HT SoftLaurelLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDZBlooms(on: root)
        addJDZStems(on: root)
        addJDZLeaves(on: root)
        addJDZBees(on: root)
        addJDZDew(on: root)
        addJDZGrass(on: root)
        addJDZButterfly(on: root)
        addJDZStone(on: root)
        addJDZSoil(on: root)
        addJDZCloth(on: root)
        addJDZBase(on: root)
        addJDZShadow(on: root)
        polishSoftLaurelLabelMossCrestMaterials(on: root)
    }

    private static func addJDZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDZStems(on root: SCNNode) {
        if root.childNode(withName: "htJDZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDZBees(on root: SCNNode) {
        if root.childNode(withName: "htJDZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDZDew(on root: SCNNode) {
        if root.childNode(withName: "htJDZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDZStone(on root: SCNNode) {
        if root.childNode(withName: "htJDZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDZBase(on root: SCNNode) {
        if root.childNode(withName: "htJDZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
