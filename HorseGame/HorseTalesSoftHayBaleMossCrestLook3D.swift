import SceneKit
import UIKit

/// Soft HT SoftHayBaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayBaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHneBlooms(on: root)
        addHneStems(on: root)
        addHneLeaves(on: root)
        addHneBees(on: root)
        addHneDew(on: root)
        addHneGrass(on: root)
        addHneButterfly(on: root)
        addHneStone(on: root)
        addHneSoil(on: root)
        addHneCloth(on: root)
        addHneBase(on: root)
        addHneShadow(on: root)
        polishSoftHayBaleMossCrestMaterials(on: root)
    }

    private static func addHneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayBaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHneStems(on root: SCNNode) {
        if root.childNode(withName: "htHneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayBaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayBaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHneBees(on root: SCNNode) {
        if root.childNode(withName: "htHneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayBaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHneDew(on root: SCNNode) {
        if root.childNode(withName: "htHneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayBaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHneGrass(on root: SCNNode) {
        if root.childNode(withName: "htHneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayBaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayBaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHneStone(on root: SCNNode) {
        if root.childNode(withName: "htHneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayBaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHneSoil(on root: SCNNode) {
        if root.childNode(withName: "htHneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayBaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHneCloth(on root: SCNNode) {
        if root.childNode(withName: "htHneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayBaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHneBase(on root: SCNNode) {
        if root.childNode(withName: "htHneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayBaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHneShadow(on root: SCNNode) {
        if root.childNode(withName: "htHneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHneShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayBaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayBaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
