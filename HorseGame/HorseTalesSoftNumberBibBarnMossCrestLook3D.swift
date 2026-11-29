import SceneKit
import UIKit

/// Soft HT SoftNumberBibBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberBibBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMIBlooms(on: root)
        addIMIStems(on: root)
        addIMILeaves(on: root)
        addIMIBees(on: root)
        addIMIDew(on: root)
        addIMIGrass(on: root)
        addIMIButterfly(on: root)
        addIMIStone(on: root)
        addIMISoil(on: root)
        addIMICloth(on: root)
        addIMIBase(on: root)
        addIMIShadow(on: root)
        polishSoftNumberBibBarnMossCrestMaterials(on: root)
    }

    private static func addIMIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberBibBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMIStems(on root: SCNNode) {
        if root.childNode(withName: "htIMIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberBibBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberBibBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMIBees(on root: SCNNode) {
        if root.childNode(withName: "htIMIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberBibBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMIDew(on root: SCNNode) {
        if root.childNode(withName: "htIMIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberBibBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberBibBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberBibBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMIStone(on root: SCNNode) {
        if root.childNode(withName: "htIMIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberBibBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMISoil(on root: SCNNode) {
        if root.childNode(withName: "htIMISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberBibBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMICloth(on root: SCNNode) {
        if root.childNode(withName: "htIMICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberBibBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMIBase(on root: SCNNode) {
        if root.childNode(withName: "htIMIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberBibBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberBibBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberBibBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
