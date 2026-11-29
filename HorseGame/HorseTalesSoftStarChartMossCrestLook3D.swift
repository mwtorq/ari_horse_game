import SceneKit
import UIKit

/// Soft HT SoftStarChartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarChartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYkoBlooms(on: root)
        addYkoStems(on: root)
        addYkoLeaves(on: root)
        addYkoBees(on: root)
        addYkoDew(on: root)
        addYkoGrass(on: root)
        addYkoButterfly(on: root)
        addYkoStone(on: root)
        addYkoSoil(on: root)
        addYkoCloth(on: root)
        addYkoBase(on: root)
        addYkoShadow(on: root)
        polishSoftStarChartMossCrestMaterials(on: root)
    }

    private static func addYkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarChartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkoStems(on root: SCNNode) {
        if root.childNode(withName: "htYkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarChartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarChartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYkoBees(on root: SCNNode) {
        if root.childNode(withName: "htYkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarChartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkoDew(on root: SCNNode) {
        if root.childNode(withName: "htYkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarChartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htYkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarChartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarChartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkoStone(on root: SCNNode) {
        if root.childNode(withName: "htYkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarChartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htYkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarChartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htYkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarChartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkoBase(on root: SCNNode) {
        if root.childNode(withName: "htYkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarChartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htYkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkoShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarChartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarChartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
