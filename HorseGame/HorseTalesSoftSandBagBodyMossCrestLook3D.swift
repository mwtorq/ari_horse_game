import SceneKit
import UIKit

/// Soft HT SoftSandBagBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandBagBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUEBlooms(on: root)
        addEUEStems(on: root)
        addEUELeaves(on: root)
        addEUEBees(on: root)
        addEUEDew(on: root)
        addEUEGrass(on: root)
        addEUEButterfly(on: root)
        addEUEStone(on: root)
        addEUESoil(on: root)
        addEUECloth(on: root)
        addEUEBase(on: root)
        addEUEShadow(on: root)
        polishSoftSandBagBodyMossCrestMaterials(on: root)
    }

    private static func addEUEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandBagBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUEStems(on root: SCNNode) {
        if root.childNode(withName: "htEUEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandBagBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandBagBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUEBees(on root: SCNNode) {
        if root.childNode(withName: "htEUEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandBagBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUEDew(on root: SCNNode) {
        if root.childNode(withName: "htEUEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandBagBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandBagBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandBagBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUEStone(on root: SCNNode) {
        if root.childNode(withName: "htEUEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandBagBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUESoil(on root: SCNNode) {
        if root.childNode(withName: "htEUESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandBagBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUECloth(on root: SCNNode) {
        if root.childNode(withName: "htEUECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandBagBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUEBase(on root: SCNNode) {
        if root.childNode(withName: "htEUEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandBagBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandBagBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandBagBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
