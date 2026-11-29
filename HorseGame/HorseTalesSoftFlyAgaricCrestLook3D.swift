import SceneKit
import UIKit

/// Soft HT SoftFlyAgaricCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlyAgaricCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSooBlooms(on: root)
        addSooStems(on: root)
        addSooLeaves(on: root)
        addSooBees(on: root)
        addSooDew(on: root)
        addSooGrass(on: root)
        addSooButterfly(on: root)
        addSooStone(on: root)
        addSooSoil(on: root)
        addSooCloth(on: root)
        addSooBase(on: root)
        addSooShadow(on: root)
        polishSoftFlyAgaricCrestMaterials(on: root)
    }

    private static func addSooBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSooBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlyAgaricCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSooStems(on root: SCNNode) {
        if root.childNode(withName: "htSooStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlyAgaricCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSooLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSooLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlyAgaricCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSooBees(on root: SCNNode) {
        if root.childNode(withName: "htSooBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlyAgaricCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSooDew(on root: SCNNode) {
        if root.childNode(withName: "htSooDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlyAgaricCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSooGrass(on root: SCNNode) {
        if root.childNode(withName: "htSooGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlyAgaricCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSooButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSooButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlyAgaricCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSooStone(on root: SCNNode) {
        if root.childNode(withName: "htSooStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlyAgaricCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSooSoil(on root: SCNNode) {
        if root.childNode(withName: "htSooSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyAgaricCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSooCloth(on root: SCNNode) {
        if root.childNode(withName: "htSooCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyAgaricCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSooBase(on root: SCNNode) {
        if root.childNode(withName: "htSooBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyAgaricCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSooShadow(on root: SCNNode) {
        if root.childNode(withName: "htSooShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSooShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyAgaricCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlyAgaricCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
