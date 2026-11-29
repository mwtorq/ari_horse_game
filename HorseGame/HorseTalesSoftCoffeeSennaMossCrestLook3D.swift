import SceneKit
import UIKit

/// Soft HT SoftCoffeeSennaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoffeeSennaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABABlooms(on: root)
        addABAStems(on: root)
        addABALeaves(on: root)
        addABABees(on: root)
        addABADew(on: root)
        addABAGrass(on: root)
        addABAButterfly(on: root)
        addABAStone(on: root)
        addABASoil(on: root)
        addABACloth(on: root)
        addABABase(on: root)
        addABAShadow(on: root)
        polishSoftCoffeeSennaMossCrestMaterials(on: root)
    }

    private static func addABABlooms(on root: SCNNode) {
        if root.childNode(withName: "htABABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoffeeSennaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABAStems(on root: SCNNode) {
        if root.childNode(withName: "htABAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoffeeSennaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABALeaves(on root: SCNNode) {
        if root.childNode(withName: "htABALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoffeeSennaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABABees(on root: SCNNode) {
        if root.childNode(withName: "htABABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoffeeSennaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABADew(on root: SCNNode) {
        if root.childNode(withName: "htABADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoffeeSennaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABAGrass(on root: SCNNode) {
        if root.childNode(withName: "htABAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoffeeSennaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoffeeSennaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABAStone(on root: SCNNode) {
        if root.childNode(withName: "htABAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoffeeSennaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABASoil(on root: SCNNode) {
        if root.childNode(withName: "htABASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeSennaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABACloth(on root: SCNNode) {
        if root.childNode(withName: "htABACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeSennaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABABase(on root: SCNNode) {
        if root.childNode(withName: "htABABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeSennaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABAShadow(on root: SCNNode) {
        if root.childNode(withName: "htABAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoffeeSennaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoffeeSennaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
