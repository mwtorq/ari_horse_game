import SceneKit
import UIKit

/// Soft HT SoftCrossTieWallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieWallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCZBlooms(on: root)
        addHCZStems(on: root)
        addHCZLeaves(on: root)
        addHCZBees(on: root)
        addHCZDew(on: root)
        addHCZGrass(on: root)
        addHCZButterfly(on: root)
        addHCZStone(on: root)
        addHCZSoil(on: root)
        addHCZCloth(on: root)
        addHCZBase(on: root)
        addHCZShadow(on: root)
        polishSoftCrossTieWallMossCrestMaterials(on: root)
    }

    private static func addHCZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieWallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCZStems(on root: SCNNode) {
        if root.childNode(withName: "htHCZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieWallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieWallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCZBees(on root: SCNNode) {
        if root.childNode(withName: "htHCZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieWallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCZDew(on root: SCNNode) {
        if root.childNode(withName: "htHCZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieWallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieWallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieWallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCZStone(on root: SCNNode) {
        if root.childNode(withName: "htHCZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieWallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieWallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieWallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCZBase(on root: SCNNode) {
        if root.childNode(withName: "htHCZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieWallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieWallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieWallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
