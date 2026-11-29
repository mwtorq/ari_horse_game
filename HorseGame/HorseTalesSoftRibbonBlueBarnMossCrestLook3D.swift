import SceneKit
import UIKit

/// Soft HT SoftRibbonBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINOBlooms(on: root)
        addINOStems(on: root)
        addINOLeaves(on: root)
        addINOBees(on: root)
        addINODew(on: root)
        addINOGrass(on: root)
        addINOButterfly(on: root)
        addINOStone(on: root)
        addINOSoil(on: root)
        addINOCloth(on: root)
        addINOBase(on: root)
        addINOShadow(on: root)
        polishSoftRibbonBlueBarnMossCrestMaterials(on: root)
    }

    private static func addINOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINOStems(on root: SCNNode) {
        if root.childNode(withName: "htINOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINOBees(on root: SCNNode) {
        if root.childNode(withName: "htINOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINODew(on root: SCNNode) {
        if root.childNode(withName: "htINODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINOGrass(on root: SCNNode) {
        if root.childNode(withName: "htINOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINOStone(on root: SCNNode) {
        if root.childNode(withName: "htINOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINOSoil(on root: SCNNode) {
        if root.childNode(withName: "htINOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINOCloth(on root: SCNNode) {
        if root.childNode(withName: "htINOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINOBase(on root: SCNNode) {
        if root.childNode(withName: "htINOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINOShadow(on root: SCNNode) {
        if root.childNode(withName: "htINOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRibbonBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
