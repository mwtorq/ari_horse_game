import SceneKit
import UIKit

/// Soft HT SoftHarvestCrownMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHarvestCrownMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFneBlooms(on: root)
        addFneStems(on: root)
        addFneLeaves(on: root)
        addFneBees(on: root)
        addFneDew(on: root)
        addFneGrass(on: root)
        addFneButterfly(on: root)
        addFneStone(on: root)
        addFneSoil(on: root)
        addFneCloth(on: root)
        addFneBase(on: root)
        addFneShadow(on: root)
        polishSoftHarvestCrownMossCrestMaterials(on: root)
    }

    private static func addFneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHarvestCrownMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFneStems(on root: SCNNode) {
        if root.childNode(withName: "htFneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHarvestCrownMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHarvestCrownMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFneBees(on root: SCNNode) {
        if root.childNode(withName: "htFneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHarvestCrownMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFneDew(on root: SCNNode) {
        if root.childNode(withName: "htFneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHarvestCrownMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFneGrass(on root: SCNNode) {
        if root.childNode(withName: "htFneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHarvestCrownMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHarvestCrownMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFneStone(on root: SCNNode) {
        if root.childNode(withName: "htFneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHarvestCrownMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFneSoil(on root: SCNNode) {
        if root.childNode(withName: "htFneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHarvestCrownMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFneCloth(on root: SCNNode) {
        if root.childNode(withName: "htFneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHarvestCrownMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFneBase(on root: SCNNode) {
        if root.childNode(withName: "htFneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHarvestCrownMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFneShadow(on root: SCNNode) {
        if root.childNode(withName: "htFneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFneShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHarvestCrownMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHarvestCrownMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
