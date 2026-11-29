import SceneKit
import UIKit

/// Soft HT SoftCrossTieBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDQBlooms(on: root)
        addHDQStems(on: root)
        addHDQLeaves(on: root)
        addHDQBees(on: root)
        addHDQDew(on: root)
        addHDQGrass(on: root)
        addHDQButterfly(on: root)
        addHDQStone(on: root)
        addHDQSoil(on: root)
        addHDQCloth(on: root)
        addHDQBase(on: root)
        addHDQShadow(on: root)
        polishSoftCrossTieBootMossCrestMaterials(on: root)
    }

    private static func addHDQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDQStems(on root: SCNNode) {
        if root.childNode(withName: "htHDQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDQBees(on root: SCNNode) {
        if root.childNode(withName: "htHDQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDQDew(on root: SCNNode) {
        if root.childNode(withName: "htHDQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDQStone(on root: SCNNode) {
        if root.childNode(withName: "htHDQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDQBase(on root: SCNNode) {
        if root.childNode(withName: "htHDQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
