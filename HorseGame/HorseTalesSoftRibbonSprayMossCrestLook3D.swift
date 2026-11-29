import SceneKit
import UIKit

/// Soft HT SoftRibbonSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOABlooms(on: root)
        addIOAStems(on: root)
        addIOALeaves(on: root)
        addIOABees(on: root)
        addIOADew(on: root)
        addIOAGrass(on: root)
        addIOAButterfly(on: root)
        addIOAStone(on: root)
        addIOASoil(on: root)
        addIOACloth(on: root)
        addIOABase(on: root)
        addIOAShadow(on: root)
        polishSoftRibbonSprayMossCrestMaterials(on: root)
    }

    private static func addIOABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOAStems(on root: SCNNode) {
        if root.childNode(withName: "htIOAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOABees(on root: SCNNode) {
        if root.childNode(withName: "htIOABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOADew(on root: SCNNode) {
        if root.childNode(withName: "htIOADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOAStone(on root: SCNNode) {
        if root.childNode(withName: "htIOAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOASoil(on root: SCNNode) {
        if root.childNode(withName: "htIOASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOACloth(on root: SCNNode) {
        if root.childNode(withName: "htIOACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOABase(on root: SCNNode) {
        if root.childNode(withName: "htIOABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
