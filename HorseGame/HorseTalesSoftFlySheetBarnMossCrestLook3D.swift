import SceneKit
import UIKit

/// Soft HT SoftFlySheetBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlySheetBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGMBlooms(on: root)
        addFGMStems(on: root)
        addFGMLeaves(on: root)
        addFGMBees(on: root)
        addFGMDew(on: root)
        addFGMGrass(on: root)
        addFGMButterfly(on: root)
        addFGMStone(on: root)
        addFGMSoil(on: root)
        addFGMCloth(on: root)
        addFGMBase(on: root)
        addFGMShadow(on: root)
        polishSoftFlySheetBarnMossCrestMaterials(on: root)
    }

    private static func addFGMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlySheetBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGMStems(on root: SCNNode) {
        if root.childNode(withName: "htFGMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlySheetBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlySheetBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGMBees(on root: SCNNode) {
        if root.childNode(withName: "htFGMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlySheetBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGMDew(on root: SCNNode) {
        if root.childNode(withName: "htFGMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlySheetBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlySheetBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlySheetBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGMStone(on root: SCNNode) {
        if root.childNode(withName: "htFGMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlySheetBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlySheetBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlySheetBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGMBase(on root: SCNNode) {
        if root.childNode(withName: "htFGMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlySheetBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlySheetBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlySheetBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
