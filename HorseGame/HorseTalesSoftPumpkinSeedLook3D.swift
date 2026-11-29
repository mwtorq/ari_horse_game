import SceneKit
import UIKit

/// Soft HT SoftPumpkinSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPumpkinSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addPksBlooms(on: root)
        addPksStems(on: root)
        addPksLeaves(on: root)
        addPksBees(on: root)
        addPksDew(on: root)
        addPksGrass(on: root)
        addPksButterfly(on: root)
        addPksStone(on: root)
        addPksSoil(on: root)
        addPksCloth(on: root)
        addPksBase(on: root)
        addPksShadow(on: root)
        polishSoftPumpkinSeedMaterials(on: root)
    }

    private static func addPksBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPksBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPumpkinSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPksStems(on root: SCNNode) {
        if root.childNode(withName: "htPksStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPumpkinSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPksLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPksLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPumpkinSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPksBees(on root: SCNNode) {
        if root.childNode(withName: "htPksBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPumpkinSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPksDew(on root: SCNNode) {
        if root.childNode(withName: "htPksDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPumpkinSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPksGrass(on root: SCNNode) {
        if root.childNode(withName: "htPksGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPumpkinSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPksButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPksButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPumpkinSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPksStone(on root: SCNNode) {
        if root.childNode(withName: "htPksStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPumpkinSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPksSoil(on root: SCNNode) {
        if root.childNode(withName: "htPksSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPksCloth(on root: SCNNode) {
        if root.childNode(withName: "htPksCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPksBase(on root: SCNNode) {
        if root.childNode(withName: "htPksBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPksShadow(on root: SCNNode) {
        if root.childNode(withName: "htPksShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPksShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPumpkinSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
