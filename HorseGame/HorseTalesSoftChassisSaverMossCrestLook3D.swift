import SceneKit
import UIKit

/// Soft HT SoftChassisSaverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChassisSaverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQZBlooms(on: root)
        addEQZStems(on: root)
        addEQZLeaves(on: root)
        addEQZBees(on: root)
        addEQZDew(on: root)
        addEQZGrass(on: root)
        addEQZButterfly(on: root)
        addEQZStone(on: root)
        addEQZSoil(on: root)
        addEQZCloth(on: root)
        addEQZBase(on: root)
        addEQZShadow(on: root)
        polishSoftChassisSaverMossCrestMaterials(on: root)
    }

    private static func addEQZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChassisSaverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQZStems(on root: SCNNode) {
        if root.childNode(withName: "htEQZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChassisSaverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChassisSaverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQZBees(on root: SCNNode) {
        if root.childNode(withName: "htEQZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChassisSaverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQZDew(on root: SCNNode) {
        if root.childNode(withName: "htEQZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChassisSaverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChassisSaverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChassisSaverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQZStone(on root: SCNNode) {
        if root.childNode(withName: "htEQZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChassisSaverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChassisSaverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChassisSaverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQZBase(on root: SCNNode) {
        if root.childNode(withName: "htEQZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChassisSaverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChassisSaverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChassisSaverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
