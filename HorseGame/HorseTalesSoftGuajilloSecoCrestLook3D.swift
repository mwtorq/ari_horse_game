import SceneKit
import UIKit

/// Soft HT SoftGuajilloSecoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuajilloSecoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGjsBlooms(on: root)
        addGjsStems(on: root)
        addGjsLeaves(on: root)
        addGjsBees(on: root)
        addGjsDew(on: root)
        addGjsGrass(on: root)
        addGjsButterfly(on: root)
        addGjsStone(on: root)
        addGjsSoil(on: root)
        addGjsCloth(on: root)
        addGjsBase(on: root)
        addGjsShadow(on: root)
        polishSoftGuajilloSecoCrestMaterials(on: root)
    }

    private static func addGjsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGjsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuajilloSecoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGjsStems(on root: SCNNode) {
        if root.childNode(withName: "htGjsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuajilloSecoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGjsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGjsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuajilloSecoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGjsBees(on root: SCNNode) {
        if root.childNode(withName: "htGjsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuajilloSecoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGjsDew(on root: SCNNode) {
        if root.childNode(withName: "htGjsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuajilloSecoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGjsGrass(on root: SCNNode) {
        if root.childNode(withName: "htGjsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuajilloSecoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGjsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGjsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuajilloSecoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGjsStone(on root: SCNNode) {
        if root.childNode(withName: "htGjsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuajilloSecoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGjsSoil(on root: SCNNode) {
        if root.childNode(withName: "htGjsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuajilloSecoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGjsCloth(on root: SCNNode) {
        if root.childNode(withName: "htGjsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuajilloSecoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGjsBase(on root: SCNNode) {
        if root.childNode(withName: "htGjsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuajilloSecoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGjsShadow(on root: SCNNode) {
        if root.childNode(withName: "htGjsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGjsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuajilloSecoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuajilloSecoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
