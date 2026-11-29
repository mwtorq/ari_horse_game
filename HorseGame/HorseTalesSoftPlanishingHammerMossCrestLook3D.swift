import SceneKit
import UIKit

/// Soft HT SoftPlanishingHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlanishingHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUCBlooms(on: root)
        addEUCStems(on: root)
        addEUCLeaves(on: root)
        addEUCBees(on: root)
        addEUCDew(on: root)
        addEUCGrass(on: root)
        addEUCButterfly(on: root)
        addEUCStone(on: root)
        addEUCSoil(on: root)
        addEUCCloth(on: root)
        addEUCBase(on: root)
        addEUCShadow(on: root)
        polishSoftPlanishingHammerMossCrestMaterials(on: root)
    }

    private static func addEUCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlanishingHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUCStems(on root: SCNNode) {
        if root.childNode(withName: "htEUCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlanishingHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlanishingHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUCBees(on root: SCNNode) {
        if root.childNode(withName: "htEUCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlanishingHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUCDew(on root: SCNNode) {
        if root.childNode(withName: "htEUCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlanishingHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlanishingHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlanishingHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUCStone(on root: SCNNode) {
        if root.childNode(withName: "htEUCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlanishingHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlanishingHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlanishingHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUCBase(on root: SCNNode) {
        if root.childNode(withName: "htEUCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlanishingHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlanishingHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlanishingHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
