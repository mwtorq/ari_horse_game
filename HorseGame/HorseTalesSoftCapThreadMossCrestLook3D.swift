import SceneKit
import UIKit

/// Soft HT SoftCapThreadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapThreadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWZBlooms(on: root)
        addJWZStems(on: root)
        addJWZLeaves(on: root)
        addJWZBees(on: root)
        addJWZDew(on: root)
        addJWZGrass(on: root)
        addJWZButterfly(on: root)
        addJWZStone(on: root)
        addJWZSoil(on: root)
        addJWZCloth(on: root)
        addJWZBase(on: root)
        addJWZShadow(on: root)
        polishSoftCapThreadMossCrestMaterials(on: root)
    }

    private static func addJWZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapThreadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWZStems(on root: SCNNode) {
        if root.childNode(withName: "htJWZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapThreadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapThreadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWZBees(on root: SCNNode) {
        if root.childNode(withName: "htJWZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapThreadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWZDew(on root: SCNNode) {
        if root.childNode(withName: "htJWZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapThreadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapThreadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapThreadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWZStone(on root: SCNNode) {
        if root.childNode(withName: "htJWZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapThreadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapThreadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapThreadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWZBase(on root: SCNNode) {
        if root.childNode(withName: "htJWZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapThreadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapThreadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapThreadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
