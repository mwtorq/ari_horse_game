import SceneKit
import UIKit

/// Soft HT SoftHalterTrainingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterTrainingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSOBlooms(on: root)
        addHSOStems(on: root)
        addHSOLeaves(on: root)
        addHSOBees(on: root)
        addHSODew(on: root)
        addHSOGrass(on: root)
        addHSOButterfly(on: root)
        addHSOStone(on: root)
        addHSOSoil(on: root)
        addHSOCloth(on: root)
        addHSOBase(on: root)
        addHSOShadow(on: root)
        polishSoftHalterTrainingMossCrestMaterials(on: root)
    }

    private static func addHSOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterTrainingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSOStems(on root: SCNNode) {
        if root.childNode(withName: "htHSOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterTrainingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterTrainingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSOBees(on root: SCNNode) {
        if root.childNode(withName: "htHSOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterTrainingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSODew(on root: SCNNode) {
        if root.childNode(withName: "htHSODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterTrainingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterTrainingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterTrainingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSOStone(on root: SCNNode) {
        if root.childNode(withName: "htHSOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterTrainingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTrainingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTrainingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSOBase(on root: SCNNode) {
        if root.childNode(withName: "htHSOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTrainingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTrainingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterTrainingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
