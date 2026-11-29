import SceneKit
import UIKit

/// Soft HT SoftHalterRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRQBlooms(on: root)
        addHRQStems(on: root)
        addHRQLeaves(on: root)
        addHRQBees(on: root)
        addHRQDew(on: root)
        addHRQGrass(on: root)
        addHRQButterfly(on: root)
        addHRQStone(on: root)
        addHRQSoil(on: root)
        addHRQCloth(on: root)
        addHRQBase(on: root)
        addHRQShadow(on: root)
        polishSoftHalterRingMossCrestMaterials(on: root)
    }

    private static func addHRQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRQStems(on root: SCNNode) {
        if root.childNode(withName: "htHRQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRQBees(on root: SCNNode) {
        if root.childNode(withName: "htHRQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRQDew(on root: SCNNode) {
        if root.childNode(withName: "htHRQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRQStone(on root: SCNNode) {
        if root.childNode(withName: "htHRQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRQBase(on root: SCNNode) {
        if root.childNode(withName: "htHRQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
