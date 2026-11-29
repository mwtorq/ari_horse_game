import SceneKit
import UIKit

/// Soft HT SoftBuckeyeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckeyeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDneBlooms(on: root)
        addDneStems(on: root)
        addDneLeaves(on: root)
        addDneBees(on: root)
        addDneDew(on: root)
        addDneGrass(on: root)
        addDneButterfly(on: root)
        addDneStone(on: root)
        addDneSoil(on: root)
        addDneCloth(on: root)
        addDneBase(on: root)
        addDneShadow(on: root)
        polishSoftBuckeyeMossCrestMaterials(on: root)
    }

    private static func addDneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckeyeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDneStems(on root: SCNNode) {
        if root.childNode(withName: "htDneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckeyeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckeyeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDneBees(on root: SCNNode) {
        if root.childNode(withName: "htDneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckeyeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDneDew(on root: SCNNode) {
        if root.childNode(withName: "htDneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckeyeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDneGrass(on root: SCNNode) {
        if root.childNode(withName: "htDneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckeyeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckeyeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDneStone(on root: SCNNode) {
        if root.childNode(withName: "htDneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckeyeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDneSoil(on root: SCNNode) {
        if root.childNode(withName: "htDneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckeyeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDneCloth(on root: SCNNode) {
        if root.childNode(withName: "htDneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckeyeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDneBase(on root: SCNNode) {
        if root.childNode(withName: "htDneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckeyeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDneShadow(on root: SCNNode) {
        if root.childNode(withName: "htDneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDneShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckeyeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckeyeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
