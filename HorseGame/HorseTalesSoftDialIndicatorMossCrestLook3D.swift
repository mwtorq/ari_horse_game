import SceneKit
import UIKit

/// Soft HT SoftDialIndicatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDialIndicatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFOBlooms(on: root)
        addEFOStems(on: root)
        addEFOLeaves(on: root)
        addEFOBees(on: root)
        addEFODew(on: root)
        addEFOGrass(on: root)
        addEFOButterfly(on: root)
        addEFOStone(on: root)
        addEFOSoil(on: root)
        addEFOCloth(on: root)
        addEFOBase(on: root)
        addEFOShadow(on: root)
        polishSoftDialIndicatorMossCrestMaterials(on: root)
    }

    private static func addEFOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDialIndicatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFOStems(on root: SCNNode) {
        if root.childNode(withName: "htEFOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDialIndicatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDialIndicatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFOBees(on root: SCNNode) {
        if root.childNode(withName: "htEFOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDialIndicatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFODew(on root: SCNNode) {
        if root.childNode(withName: "htEFODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDialIndicatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDialIndicatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDialIndicatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFOStone(on root: SCNNode) {
        if root.childNode(withName: "htEFOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDialIndicatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDialIndicatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDialIndicatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFOBase(on root: SCNNode) {
        if root.childNode(withName: "htEFOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDialIndicatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDialIndicatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDialIndicatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
