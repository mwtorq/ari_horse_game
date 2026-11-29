import SceneKit
import UIKit

/// Soft HT SoftHarrierNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHarrierNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJWBlooms(on: root)
        addBJWStems(on: root)
        addBJWLeaves(on: root)
        addBJWBees(on: root)
        addBJWDew(on: root)
        addBJWGrass(on: root)
        addBJWButterfly(on: root)
        addBJWStone(on: root)
        addBJWSoil(on: root)
        addBJWCloth(on: root)
        addBJWBase(on: root)
        addBJWShadow(on: root)
        polishSoftHarrierNestMossCrestMaterials(on: root)
    }

    private static func addBJWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHarrierNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJWStems(on root: SCNNode) {
        if root.childNode(withName: "htBJWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHarrierNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHarrierNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJWBees(on root: SCNNode) {
        if root.childNode(withName: "htBJWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHarrierNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJWDew(on root: SCNNode) {
        if root.childNode(withName: "htBJWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHarrierNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHarrierNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHarrierNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJWStone(on root: SCNNode) {
        if root.childNode(withName: "htBJWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHarrierNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHarrierNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHarrierNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJWBase(on root: SCNNode) {
        if root.childNode(withName: "htBJWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHarrierNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHarrierNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHarrierNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
