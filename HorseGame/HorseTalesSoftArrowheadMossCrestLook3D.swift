import SceneKit
import UIKit

/// Soft HT SoftArrowheadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArrowheadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNakBlooms(on: root)
        addNakStems(on: root)
        addNakLeaves(on: root)
        addNakBees(on: root)
        addNakDew(on: root)
        addNakGrass(on: root)
        addNakButterfly(on: root)
        addNakStone(on: root)
        addNakSoil(on: root)
        addNakCloth(on: root)
        addNakBase(on: root)
        addNakShadow(on: root)
        polishSoftArrowheadMossCrestMaterials(on: root)
    }

    private static func addNakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softArrowheadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNakStems(on root: SCNNode) {
        if root.childNode(withName: "htNakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softArrowheadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softArrowheadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNakBees(on root: SCNNode) {
        if root.childNode(withName: "htNakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softArrowheadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNakDew(on root: SCNNode) {
        if root.childNode(withName: "htNakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softArrowheadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNakGrass(on root: SCNNode) {
        if root.childNode(withName: "htNakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softArrowheadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softArrowheadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNakStone(on root: SCNNode) {
        if root.childNode(withName: "htNakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softArrowheadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNakSoil(on root: SCNNode) {
        if root.childNode(withName: "htNakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArrowheadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNakCloth(on root: SCNNode) {
        if root.childNode(withName: "htNakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArrowheadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNakBase(on root: SCNNode) {
        if root.childNode(withName: "htNakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArrowheadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNakShadow(on root: SCNNode) {
        if root.childNode(withName: "htNakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNakShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArrowheadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArrowheadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
