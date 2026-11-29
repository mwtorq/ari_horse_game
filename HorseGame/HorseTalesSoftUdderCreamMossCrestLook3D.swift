import SceneKit
import UIKit

/// Soft HT SoftUdderCreamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUdderCreamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIWBlooms(on: root)
        addCIWStems(on: root)
        addCIWLeaves(on: root)
        addCIWBees(on: root)
        addCIWDew(on: root)
        addCIWGrass(on: root)
        addCIWButterfly(on: root)
        addCIWStone(on: root)
        addCIWSoil(on: root)
        addCIWCloth(on: root)
        addCIWBase(on: root)
        addCIWShadow(on: root)
        polishSoftUdderCreamMossCrestMaterials(on: root)
    }

    private static func addCIWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softUdderCreamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIWStems(on root: SCNNode) {
        if root.childNode(withName: "htCIWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softUdderCreamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softUdderCreamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIWBees(on root: SCNNode) {
        if root.childNode(withName: "htCIWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softUdderCreamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIWDew(on root: SCNNode) {
        if root.childNode(withName: "htCIWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softUdderCreamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softUdderCreamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softUdderCreamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIWStone(on root: SCNNode) {
        if root.childNode(withName: "htCIWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softUdderCreamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUdderCreamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUdderCreamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIWBase(on root: SCNNode) {
        if root.childNode(withName: "htCIWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUdderCreamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUdderCreamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUdderCreamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
