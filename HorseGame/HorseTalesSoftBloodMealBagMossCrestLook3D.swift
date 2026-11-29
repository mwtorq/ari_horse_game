import SceneKit
import UIKit

/// Soft HT SoftBloodMealBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBloodMealBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQMBlooms(on: root)
        addDQMStems(on: root)
        addDQMLeaves(on: root)
        addDQMBees(on: root)
        addDQMDew(on: root)
        addDQMGrass(on: root)
        addDQMButterfly(on: root)
        addDQMStone(on: root)
        addDQMSoil(on: root)
        addDQMCloth(on: root)
        addDQMBase(on: root)
        addDQMShadow(on: root)
        polishSoftBloodMealBagMossCrestMaterials(on: root)
    }

    private static func addDQMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBloodMealBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQMStems(on root: SCNNode) {
        if root.childNode(withName: "htDQMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBloodMealBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBloodMealBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQMBees(on root: SCNNode) {
        if root.childNode(withName: "htDQMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBloodMealBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQMDew(on root: SCNNode) {
        if root.childNode(withName: "htDQMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBloodMealBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBloodMealBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBloodMealBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQMStone(on root: SCNNode) {
        if root.childNode(withName: "htDQMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBloodMealBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBloodMealBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBloodMealBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQMBase(on root: SCNNode) {
        if root.childNode(withName: "htDQMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBloodMealBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBloodMealBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBloodMealBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
