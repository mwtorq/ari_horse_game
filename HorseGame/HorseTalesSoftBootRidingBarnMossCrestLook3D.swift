import SceneKit
import UIKit

/// Soft HT SoftBootRidingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootRidingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEYBlooms(on: root)
        addIEYStems(on: root)
        addIEYLeaves(on: root)
        addIEYBees(on: root)
        addIEYDew(on: root)
        addIEYGrass(on: root)
        addIEYButterfly(on: root)
        addIEYStone(on: root)
        addIEYSoil(on: root)
        addIEYCloth(on: root)
        addIEYBase(on: root)
        addIEYShadow(on: root)
        polishSoftBootRidingBarnMossCrestMaterials(on: root)
    }

    private static func addIEYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootRidingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEYStems(on root: SCNNode) {
        if root.childNode(withName: "htIEYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootRidingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootRidingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEYBees(on root: SCNNode) {
        if root.childNode(withName: "htIEYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootRidingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEYDew(on root: SCNNode) {
        if root.childNode(withName: "htIEYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootRidingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootRidingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootRidingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEYStone(on root: SCNNode) {
        if root.childNode(withName: "htIEYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootRidingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootRidingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootRidingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEYBase(on root: SCNNode) {
        if root.childNode(withName: "htIEYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootRidingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootRidingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootRidingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
