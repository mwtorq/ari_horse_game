import SceneKit
import UIKit

/// Soft HT SoftHorizontalBandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorizontalBandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWIBlooms(on: root)
        addEWIStems(on: root)
        addEWILeaves(on: root)
        addEWIBees(on: root)
        addEWIDew(on: root)
        addEWIGrass(on: root)
        addEWIButterfly(on: root)
        addEWIStone(on: root)
        addEWISoil(on: root)
        addEWICloth(on: root)
        addEWIBase(on: root)
        addEWIShadow(on: root)
        polishSoftHorizontalBandMossCrestMaterials(on: root)
    }

    private static func addEWIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorizontalBandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWIStems(on root: SCNNode) {
        if root.childNode(withName: "htEWIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorizontalBandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorizontalBandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWIBees(on root: SCNNode) {
        if root.childNode(withName: "htEWIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorizontalBandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWIDew(on root: SCNNode) {
        if root.childNode(withName: "htEWIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorizontalBandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorizontalBandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorizontalBandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWIStone(on root: SCNNode) {
        if root.childNode(withName: "htEWIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorizontalBandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWISoil(on root: SCNNode) {
        if root.childNode(withName: "htEWISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorizontalBandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWICloth(on root: SCNNode) {
        if root.childNode(withName: "htEWICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorizontalBandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWIBase(on root: SCNNode) {
        if root.childNode(withName: "htEWIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorizontalBandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorizontalBandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorizontalBandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
