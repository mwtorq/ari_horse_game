import SceneKit
import UIKit

/// Soft HT SoftCoreopsisLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreopsisLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCqlBlooms(on: root)
        addCqlStems(on: root)
        addCqlLeaves(on: root)
        addCqlBees(on: root)
        addCqlDew(on: root)
        addCqlGrass(on: root)
        addCqlButterfly(on: root)
        addCqlStone(on: root)
        addCqlSoil(on: root)
        addCqlCloth(on: root)
        addCqlBase(on: root)
        addCqlShadow(on: root)
        polishSoftCoreopsisLeafMaterials(on: root)
    }

    private static func addCqlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCqlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreopsisLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqlStems(on root: SCNNode) {
        if root.childNode(withName: "htCqlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreopsisLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCqlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCqlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreopsisLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCqlBees(on root: SCNNode) {
        if root.childNode(withName: "htCqlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreopsisLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqlDew(on root: SCNNode) {
        if root.childNode(withName: "htCqlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreopsisLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCqlGrass(on root: SCNNode) {
        if root.childNode(withName: "htCqlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreopsisLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCqlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCqlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreopsisLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqlStone(on root: SCNNode) {
        if root.childNode(withName: "htCqlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreopsisLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCqlSoil(on root: SCNNode) {
        if root.childNode(withName: "htCqlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqlCloth(on root: SCNNode) {
        if root.childNode(withName: "htCqlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqlBase(on root: SCNNode) {
        if root.childNode(withName: "htCqlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqlShadow(on root: SCNNode) {
        if root.childNode(withName: "htCqlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreopsisLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
