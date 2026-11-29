import SceneKit
import UIKit

/// Soft HT SoftLawyerWigCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLawyerWigCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZooBlooms(on: root)
        addZooStems(on: root)
        addZooLeaves(on: root)
        addZooBees(on: root)
        addZooDew(on: root)
        addZooGrass(on: root)
        addZooButterfly(on: root)
        addZooStone(on: root)
        addZooSoil(on: root)
        addZooCloth(on: root)
        addZooBase(on: root)
        addZooShadow(on: root)
        polishSoftLawyerWigCrestMaterials(on: root)
    }

    private static func addZooBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZooBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLawyerWigCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZooStems(on root: SCNNode) {
        if root.childNode(withName: "htZooStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLawyerWigCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZooLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZooLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLawyerWigCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZooBees(on root: SCNNode) {
        if root.childNode(withName: "htZooBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLawyerWigCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZooDew(on root: SCNNode) {
        if root.childNode(withName: "htZooDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLawyerWigCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZooGrass(on root: SCNNode) {
        if root.childNode(withName: "htZooGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLawyerWigCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZooButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZooButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLawyerWigCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZooStone(on root: SCNNode) {
        if root.childNode(withName: "htZooStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLawyerWigCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZooSoil(on root: SCNNode) {
        if root.childNode(withName: "htZooSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLawyerWigCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZooCloth(on root: SCNNode) {
        if root.childNode(withName: "htZooCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLawyerWigCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZooBase(on root: SCNNode) {
        if root.childNode(withName: "htZooBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLawyerWigCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZooShadow(on root: SCNNode) {
        if root.childNode(withName: "htZooShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZooShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLawyerWigCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLawyerWigCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
