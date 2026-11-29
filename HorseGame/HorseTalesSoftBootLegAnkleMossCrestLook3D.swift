import SceneKit
import UIKit

/// Soft HT SoftBootLegAnkleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegAnkleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSZBlooms(on: root)
        addHSZStems(on: root)
        addHSZLeaves(on: root)
        addHSZBees(on: root)
        addHSZDew(on: root)
        addHSZGrass(on: root)
        addHSZButterfly(on: root)
        addHSZStone(on: root)
        addHSZSoil(on: root)
        addHSZCloth(on: root)
        addHSZBase(on: root)
        addHSZShadow(on: root)
        polishSoftBootLegAnkleMossCrestMaterials(on: root)
    }

    private static func addHSZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegAnkleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSZStems(on root: SCNNode) {
        if root.childNode(withName: "htHSZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegAnkleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegAnkleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSZBees(on root: SCNNode) {
        if root.childNode(withName: "htHSZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegAnkleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSZDew(on root: SCNNode) {
        if root.childNode(withName: "htHSZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegAnkleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegAnkleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegAnkleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSZStone(on root: SCNNode) {
        if root.childNode(withName: "htHSZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegAnkleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegAnkleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegAnkleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSZBase(on root: SCNNode) {
        if root.childNode(withName: "htHSZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegAnkleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegAnkleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegAnkleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
