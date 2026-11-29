import SceneKit
import UIKit

/// Soft HT SoftHalfDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalfDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUQBlooms(on: root)
        addAUQStems(on: root)
        addAUQLeaves(on: root)
        addAUQBees(on: root)
        addAUQDew(on: root)
        addAUQGrass(on: root)
        addAUQButterfly(on: root)
        addAUQStone(on: root)
        addAUQSoil(on: root)
        addAUQCloth(on: root)
        addAUQBase(on: root)
        addAUQShadow(on: root)
        polishSoftHalfDoorMossCrestMaterials(on: root)
    }

    private static func addAUQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalfDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUQStems(on root: SCNNode) {
        if root.childNode(withName: "htAUQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalfDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalfDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUQBees(on root: SCNNode) {
        if root.childNode(withName: "htAUQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalfDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUQDew(on root: SCNNode) {
        if root.childNode(withName: "htAUQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalfDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalfDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalfDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUQStone(on root: SCNNode) {
        if root.childNode(withName: "htAUQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalfDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalfDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalfDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUQBase(on root: SCNNode) {
        if root.childNode(withName: "htAUQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalfDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalfDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalfDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
