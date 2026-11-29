import SceneKit
import UIKit

/// Soft HT SoftPregCheckChartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPregCheckChartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDDBlooms(on: root)
        addGDDStems(on: root)
        addGDDLeaves(on: root)
        addGDDBees(on: root)
        addGDDDew(on: root)
        addGDDGrass(on: root)
        addGDDButterfly(on: root)
        addGDDStone(on: root)
        addGDDSoil(on: root)
        addGDDCloth(on: root)
        addGDDBase(on: root)
        addGDDShadow(on: root)
        polishSoftPregCheckChartMossCrestMaterials(on: root)
    }

    private static func addGDDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPregCheckChartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDDStems(on root: SCNNode) {
        if root.childNode(withName: "htGDDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPregCheckChartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPregCheckChartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDDBees(on root: SCNNode) {
        if root.childNode(withName: "htGDDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPregCheckChartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDDDew(on root: SCNNode) {
        if root.childNode(withName: "htGDDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPregCheckChartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPregCheckChartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPregCheckChartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDDStone(on root: SCNNode) {
        if root.childNode(withName: "htGDDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPregCheckChartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPregCheckChartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPregCheckChartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDDBase(on root: SCNNode) {
        if root.childNode(withName: "htGDDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPregCheckChartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPregCheckChartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPregCheckChartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
