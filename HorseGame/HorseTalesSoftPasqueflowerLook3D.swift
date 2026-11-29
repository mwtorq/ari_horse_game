import SceneKit
import UIKit

/// Soft HT SoftPasqueflower accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasqueflowerLook3D {

    static func applyAll(on root: SCNNode) {
        addPsqBlooms(on: root)
        addPsqStems(on: root)
        addPsqLeaves(on: root)
        addPsqBees(on: root)
        addPsqDew(on: root)
        addPsqGrass(on: root)
        addPsqButterfly(on: root)
        addPsqStone(on: root)
        addPsqSoil(on: root)
        addPsqCloth(on: root)
        addPsqBase(on: root)
        addPsqShadow(on: root)
        polishSoftPasqueflowerMaterials(on: root)
    }

    private static func addPsqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPsqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasqueflowerBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsqStems(on root: SCNNode) {
        if root.childNode(withName: "htPsqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasqueflowerStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPsqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasqueflowerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPsqBees(on root: SCNNode) {
        if root.childNode(withName: "htPsqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasqueflowerBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsqDew(on root: SCNNode) {
        if root.childNode(withName: "htPsqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasqueflowerDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPsqGrass(on root: SCNNode) {
        if root.childNode(withName: "htPsqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasqueflowerGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPsqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPsqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasqueflowerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsqStone(on root: SCNNode) {
        if root.childNode(withName: "htPsqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasqueflowerStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsqSoil(on root: SCNNode) {
        if root.childNode(withName: "htPsqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasqueflowerSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsqCloth(on root: SCNNode) {
        if root.childNode(withName: "htPsqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasqueflowerCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsqBase(on root: SCNNode) {
        if root.childNode(withName: "htPsqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasqueflowerBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsqShadow(on root: SCNNode) {
        if root.childNode(withName: "htPsqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasqueflowerShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasqueflowerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
