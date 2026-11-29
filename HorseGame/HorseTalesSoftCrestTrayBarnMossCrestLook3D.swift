import SceneKit
import UIKit

/// Soft HT SoftCrestTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVYBlooms(on: root)
        addJVYStems(on: root)
        addJVYLeaves(on: root)
        addJVYBees(on: root)
        addJVYDew(on: root)
        addJVYGrass(on: root)
        addJVYButterfly(on: root)
        addJVYStone(on: root)
        addJVYSoil(on: root)
        addJVYCloth(on: root)
        addJVYBase(on: root)
        addJVYShadow(on: root)
        polishSoftCrestTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJVYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVYStems(on root: SCNNode) {
        if root.childNode(withName: "htJVYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVYBees(on root: SCNNode) {
        if root.childNode(withName: "htJVYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVYDew(on root: SCNNode) {
        if root.childNode(withName: "htJVYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVYStone(on root: SCNNode) {
        if root.childNode(withName: "htJVYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVYBase(on root: SCNNode) {
        if root.childNode(withName: "htJVYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
