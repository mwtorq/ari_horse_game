import SceneKit
import UIKit

/// Soft HT SoftEdgeWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKIBlooms(on: root)
        addKKIStems(on: root)
        addKKILeaves(on: root)
        addKKIBees(on: root)
        addKKIDew(on: root)
        addKKIGrass(on: root)
        addKKIButterfly(on: root)
        addKKIStone(on: root)
        addKKISoil(on: root)
        addKKICloth(on: root)
        addKKIBase(on: root)
        addKKIShadow(on: root)
        polishSoftEdgeWashBarnMossCrestMaterials(on: root)
    }

    private static func addKKIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKIStems(on root: SCNNode) {
        if root.childNode(withName: "htKKIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKIBees(on root: SCNNode) {
        if root.childNode(withName: "htKKIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKIDew(on root: SCNNode) {
        if root.childNode(withName: "htKKIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKIStone(on root: SCNNode) {
        if root.childNode(withName: "htKKIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKISoil(on root: SCNNode) {
        if root.childNode(withName: "htKKISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKICloth(on root: SCNNode) {
        if root.childNode(withName: "htKKICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKIBase(on root: SCNNode) {
        if root.childNode(withName: "htKKIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
