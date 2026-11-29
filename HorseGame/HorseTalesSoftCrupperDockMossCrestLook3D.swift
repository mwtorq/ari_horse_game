import SceneKit
import UIKit

/// Soft HT SoftCrupperDockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrupperDockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXWBlooms(on: root)
        addBXWStems(on: root)
        addBXWLeaves(on: root)
        addBXWBees(on: root)
        addBXWDew(on: root)
        addBXWGrass(on: root)
        addBXWButterfly(on: root)
        addBXWStone(on: root)
        addBXWSoil(on: root)
        addBXWCloth(on: root)
        addBXWBase(on: root)
        addBXWShadow(on: root)
        polishSoftCrupperDockMossCrestMaterials(on: root)
    }

    private static func addBXWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrupperDockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXWStems(on root: SCNNode) {
        if root.childNode(withName: "htBXWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrupperDockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrupperDockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXWBees(on root: SCNNode) {
        if root.childNode(withName: "htBXWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrupperDockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXWDew(on root: SCNNode) {
        if root.childNode(withName: "htBXWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrupperDockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrupperDockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrupperDockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXWStone(on root: SCNNode) {
        if root.childNode(withName: "htBXWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrupperDockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrupperDockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrupperDockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXWBase(on root: SCNNode) {
        if root.childNode(withName: "htBXWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrupperDockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrupperDockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrupperDockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
