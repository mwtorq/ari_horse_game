import SceneKit
import UIKit

/// Soft HT SoftLockWasherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLockWasherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPQBlooms(on: root)
        addCPQStems(on: root)
        addCPQLeaves(on: root)
        addCPQBees(on: root)
        addCPQDew(on: root)
        addCPQGrass(on: root)
        addCPQButterfly(on: root)
        addCPQStone(on: root)
        addCPQSoil(on: root)
        addCPQCloth(on: root)
        addCPQBase(on: root)
        addCPQShadow(on: root)
        polishSoftLockWasherMossCrestMaterials(on: root)
    }

    private static func addCPQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLockWasherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPQStems(on root: SCNNode) {
        if root.childNode(withName: "htCPQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLockWasherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLockWasherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPQBees(on root: SCNNode) {
        if root.childNode(withName: "htCPQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLockWasherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPQDew(on root: SCNNode) {
        if root.childNode(withName: "htCPQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLockWasherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLockWasherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLockWasherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPQStone(on root: SCNNode) {
        if root.childNode(withName: "htCPQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLockWasherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLockWasherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLockWasherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPQBase(on root: SCNNode) {
        if root.childNode(withName: "htCPQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLockWasherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLockWasherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLockWasherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
