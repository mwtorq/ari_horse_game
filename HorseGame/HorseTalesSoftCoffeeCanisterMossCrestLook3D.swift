import SceneKit
import UIKit

/// Soft HT SoftCoffeeCanisterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoffeeCanisterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUWBlooms(on: root)
        addDUWStems(on: root)
        addDUWLeaves(on: root)
        addDUWBees(on: root)
        addDUWDew(on: root)
        addDUWGrass(on: root)
        addDUWButterfly(on: root)
        addDUWStone(on: root)
        addDUWSoil(on: root)
        addDUWCloth(on: root)
        addDUWBase(on: root)
        addDUWShadow(on: root)
        polishSoftCoffeeCanisterMossCrestMaterials(on: root)
    }

    private static func addDUWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoffeeCanisterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUWStems(on root: SCNNode) {
        if root.childNode(withName: "htDUWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoffeeCanisterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoffeeCanisterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUWBees(on root: SCNNode) {
        if root.childNode(withName: "htDUWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoffeeCanisterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUWDew(on root: SCNNode) {
        if root.childNode(withName: "htDUWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoffeeCanisterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoffeeCanisterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoffeeCanisterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUWStone(on root: SCNNode) {
        if root.childNode(withName: "htDUWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoffeeCanisterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeCanisterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeCanisterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUWBase(on root: SCNNode) {
        if root.childNode(withName: "htDUWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeCanisterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeCanisterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoffeeCanisterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
