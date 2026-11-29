import SceneKit
import UIKit

/// Soft HT SoftFlagstonePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagstonePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOIBlooms(on: root)
        addDOIStems(on: root)
        addDOILeaves(on: root)
        addDOIBees(on: root)
        addDOIDew(on: root)
        addDOIGrass(on: root)
        addDOIButterfly(on: root)
        addDOIStone(on: root)
        addDOISoil(on: root)
        addDOICloth(on: root)
        addDOIBase(on: root)
        addDOIShadow(on: root)
        polishSoftFlagstonePadMossCrestMaterials(on: root)
    }

    private static func addDOIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagstonePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOIStems(on root: SCNNode) {
        if root.childNode(withName: "htDOIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagstonePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagstonePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOIBees(on root: SCNNode) {
        if root.childNode(withName: "htDOIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagstonePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOIDew(on root: SCNNode) {
        if root.childNode(withName: "htDOIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagstonePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagstonePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagstonePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOIStone(on root: SCNNode) {
        if root.childNode(withName: "htDOIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagstonePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOISoil(on root: SCNNode) {
        if root.childNode(withName: "htDOISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagstonePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOICloth(on root: SCNNode) {
        if root.childNode(withName: "htDOICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagstonePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOIBase(on root: SCNNode) {
        if root.childNode(withName: "htDOIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagstonePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagstonePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagstonePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
