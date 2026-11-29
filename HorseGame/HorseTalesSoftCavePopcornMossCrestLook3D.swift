import SceneKit
import UIKit

/// Soft HT SoftCavePopcornMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCavePopcornMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJgyBlooms(on: root)
        addJgyStems(on: root)
        addJgyLeaves(on: root)
        addJgyBees(on: root)
        addJgyDew(on: root)
        addJgyGrass(on: root)
        addJgyButterfly(on: root)
        addJgyStone(on: root)
        addJgySoil(on: root)
        addJgyCloth(on: root)
        addJgyBase(on: root)
        addJgyShadow(on: root)
        polishSoftCavePopcornMossCrestMaterials(on: root)
    }

    private static func addJgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgyBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCavePopcornMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJgyStems(on root: SCNNode) {
        if root.childNode(withName: "htJgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgyStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCavePopcornMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgyLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCavePopcornMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJgyBees(on root: SCNNode) {
        if root.childNode(withName: "htJgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgyBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCavePopcornMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJgyDew(on root: SCNNode) {
        if root.childNode(withName: "htJgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgyDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCavePopcornMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htJgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgyGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCavePopcornMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgyButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCavePopcornMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJgyStone(on root: SCNNode) {
        if root.childNode(withName: "htJgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgyStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCavePopcornMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJgySoil(on root: SCNNode) {
        if root.childNode(withName: "htJgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgySoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCavePopcornMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htJgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgyCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCavePopcornMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJgyBase(on root: SCNNode) {
        if root.childNode(withName: "htJgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgyBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCavePopcornMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htJgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJgyShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCavePopcornMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCavePopcornMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
