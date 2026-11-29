import SceneKit
import UIKit

/// Soft HT SoftDrainGrateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrainGrateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYQBlooms(on: root)
        addFYQStems(on: root)
        addFYQLeaves(on: root)
        addFYQBees(on: root)
        addFYQDew(on: root)
        addFYQGrass(on: root)
        addFYQButterfly(on: root)
        addFYQStone(on: root)
        addFYQSoil(on: root)
        addFYQCloth(on: root)
        addFYQBase(on: root)
        addFYQShadow(on: root)
        polishSoftDrainGrateBarnMossCrestMaterials(on: root)
    }

    private static func addFYQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrainGrateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYQStems(on root: SCNNode) {
        if root.childNode(withName: "htFYQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrainGrateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrainGrateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYQBees(on root: SCNNode) {
        if root.childNode(withName: "htFYQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrainGrateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYQDew(on root: SCNNode) {
        if root.childNode(withName: "htFYQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrainGrateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrainGrateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrainGrateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYQStone(on root: SCNNode) {
        if root.childNode(withName: "htFYQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrainGrateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrainGrateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrainGrateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYQBase(on root: SCNNode) {
        if root.childNode(withName: "htFYQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrainGrateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrainGrateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrainGrateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
