import SceneKit
import UIKit

/// Soft HT SoftBeverlyShearMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeverlyShearMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVVBlooms(on: root)
        addEVVStems(on: root)
        addEVVLeaves(on: root)
        addEVVBees(on: root)
        addEVVDew(on: root)
        addEVVGrass(on: root)
        addEVVButterfly(on: root)
        addEVVStone(on: root)
        addEVVSoil(on: root)
        addEVVCloth(on: root)
        addEVVBase(on: root)
        addEVVShadow(on: root)
        polishSoftBeverlyShearMossCrestMaterials(on: root)
    }

    private static func addEVVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeverlyShearMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVVStems(on root: SCNNode) {
        if root.childNode(withName: "htEVVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeverlyShearMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeverlyShearMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVVBees(on root: SCNNode) {
        if root.childNode(withName: "htEVVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeverlyShearMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVVDew(on root: SCNNode) {
        if root.childNode(withName: "htEVVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeverlyShearMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeverlyShearMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeverlyShearMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVVStone(on root: SCNNode) {
        if root.childNode(withName: "htEVVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeverlyShearMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBeverlyShearMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBeverlyShearMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVVBase(on root: SCNNode) {
        if root.childNode(withName: "htEVVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBeverlyShearMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBeverlyShearMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeverlyShearMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
