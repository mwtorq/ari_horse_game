import SceneKit
import UIKit

/// Soft HT SoftHumaneTwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHumaneTwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMXBlooms(on: root)
        addCMXStems(on: root)
        addCMXLeaves(on: root)
        addCMXBees(on: root)
        addCMXDew(on: root)
        addCMXGrass(on: root)
        addCMXButterfly(on: root)
        addCMXStone(on: root)
        addCMXSoil(on: root)
        addCMXCloth(on: root)
        addCMXBase(on: root)
        addCMXShadow(on: root)
        polishSoftHumaneTwitchMossCrestMaterials(on: root)
    }

    private static func addCMXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHumaneTwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMXStems(on root: SCNNode) {
        if root.childNode(withName: "htCMXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHumaneTwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHumaneTwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMXBees(on root: SCNNode) {
        if root.childNode(withName: "htCMXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHumaneTwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMXDew(on root: SCNNode) {
        if root.childNode(withName: "htCMXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHumaneTwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHumaneTwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHumaneTwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMXStone(on root: SCNNode) {
        if root.childNode(withName: "htCMXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHumaneTwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHumaneTwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHumaneTwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMXBase(on root: SCNNode) {
        if root.childNode(withName: "htCMXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHumaneTwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHumaneTwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHumaneTwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
