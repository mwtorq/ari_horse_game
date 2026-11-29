import SceneKit
import UIKit

/// Soft HT SoftRibbonWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOKBlooms(on: root)
        addIOKStems(on: root)
        addIOKLeaves(on: root)
        addIOKBees(on: root)
        addIOKDew(on: root)
        addIOKGrass(on: root)
        addIOKButterfly(on: root)
        addIOKStone(on: root)
        addIOKSoil(on: root)
        addIOKCloth(on: root)
        addIOKBase(on: root)
        addIOKShadow(on: root)
        polishSoftRibbonWashBarnMossCrestMaterials(on: root)
    }

    private static func addIOKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOKStems(on root: SCNNode) {
        if root.childNode(withName: "htIOKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOKBees(on root: SCNNode) {
        if root.childNode(withName: "htIOKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOKDew(on root: SCNNode) {
        if root.childNode(withName: "htIOKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOKStone(on root: SCNNode) {
        if root.childNode(withName: "htIOKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOKBase(on root: SCNNode) {
        if root.childNode(withName: "htIOKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
