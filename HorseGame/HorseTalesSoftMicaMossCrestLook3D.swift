import SceneKit
import UIKit

/// Soft HT SoftMicaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMicaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGmwBlooms(on: root)
        addGmwStems(on: root)
        addGmwLeaves(on: root)
        addGmwBees(on: root)
        addGmwDew(on: root)
        addGmwGrass(on: root)
        addGmwButterfly(on: root)
        addGmwStone(on: root)
        addGmwSoil(on: root)
        addGmwCloth(on: root)
        addGmwBase(on: root)
        addGmwShadow(on: root)
        polishSoftMicaMossCrestMaterials(on: root)
    }

    private static func addGmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMicaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmwStems(on root: SCNNode) {
        if root.childNode(withName: "htGmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMicaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMicaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGmwBees(on root: SCNNode) {
        if root.childNode(withName: "htGmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMicaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmwDew(on root: SCNNode) {
        if root.childNode(withName: "htGmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMicaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htGmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMicaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMicaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmwStone(on root: SCNNode) {
        if root.childNode(withName: "htGmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMicaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htGmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMicaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htGmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMicaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmwBase(on root: SCNNode) {
        if root.childNode(withName: "htGmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMicaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htGmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMicaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMicaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
