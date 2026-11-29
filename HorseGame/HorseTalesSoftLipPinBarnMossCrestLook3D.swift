import SceneKit
import UIKit

/// Soft HT SoftLipPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLYBlooms(on: root)
        addKLYStems(on: root)
        addKLYLeaves(on: root)
        addKLYBees(on: root)
        addKLYDew(on: root)
        addKLYGrass(on: root)
        addKLYButterfly(on: root)
        addKLYStone(on: root)
        addKLYSoil(on: root)
        addKLYCloth(on: root)
        addKLYBase(on: root)
        addKLYShadow(on: root)
        polishSoftLipPinBarnMossCrestMaterials(on: root)
    }

    private static func addKLYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLYStems(on root: SCNNode) {
        if root.childNode(withName: "htKLYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLYBees(on root: SCNNode) {
        if root.childNode(withName: "htKLYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLYDew(on root: SCNNode) {
        if root.childNode(withName: "htKLYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLYStone(on root: SCNNode) {
        if root.childNode(withName: "htKLYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLYBase(on root: SCNNode) {
        if root.childNode(withName: "htKLYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
