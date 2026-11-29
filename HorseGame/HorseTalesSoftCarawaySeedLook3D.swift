import SceneKit
import UIKit

/// Soft HT SoftCarawaySeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarawaySeedLook3D {

    static func applyAll(on root: SCNNode) {
        addCwsBlooms(on: root)
        addCwsStems(on: root)
        addCwsLeaves(on: root)
        addCwsBees(on: root)
        addCwsDew(on: root)
        addCwsGrass(on: root)
        addCwsButterfly(on: root)
        addCwsStone(on: root)
        addCwsSoil(on: root)
        addCwsCloth(on: root)
        addCwsBase(on: root)
        addCwsShadow(on: root)
        polishSoftCarawaySeedMaterials(on: root)
    }

    private static func addCwsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCwsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarawaySeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwsStems(on root: SCNNode) {
        if root.childNode(withName: "htCwsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarawaySeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCwsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarawaySeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCwsBees(on root: SCNNode) {
        if root.childNode(withName: "htCwsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarawaySeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwsDew(on root: SCNNode) {
        if root.childNode(withName: "htCwsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarawaySeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCwsGrass(on root: SCNNode) {
        if root.childNode(withName: "htCwsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarawaySeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCwsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCwsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarawaySeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwsStone(on root: SCNNode) {
        if root.childNode(withName: "htCwsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarawaySeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwsSoil(on root: SCNNode) {
        if root.childNode(withName: "htCwsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarawaySeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwsCloth(on root: SCNNode) {
        if root.childNode(withName: "htCwsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarawaySeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwsBase(on root: SCNNode) {
        if root.childNode(withName: "htCwsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarawaySeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwsShadow(on root: SCNNode) {
        if root.childNode(withName: "htCwsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarawaySeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarawaySeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
