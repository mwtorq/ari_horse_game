import SceneKit
import UIKit

/// Soft HT SoftCombinationABMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCombinationABMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOGBlooms(on: root)
        addFOGStems(on: root)
        addFOGLeaves(on: root)
        addFOGBees(on: root)
        addFOGDew(on: root)
        addFOGGrass(on: root)
        addFOGButterfly(on: root)
        addFOGStone(on: root)
        addFOGSoil(on: root)
        addFOGCloth(on: root)
        addFOGBase(on: root)
        addFOGShadow(on: root)
        polishSoftCombinationABMossCrestMaterials(on: root)
    }

    private static func addFOGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCombinationABMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOGStems(on root: SCNNode) {
        if root.childNode(withName: "htFOGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCombinationABMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCombinationABMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOGBees(on root: SCNNode) {
        if root.childNode(withName: "htFOGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCombinationABMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOGDew(on root: SCNNode) {
        if root.childNode(withName: "htFOGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCombinationABMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCombinationABMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCombinationABMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOGStone(on root: SCNNode) {
        if root.childNode(withName: "htFOGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCombinationABMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCombinationABMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCombinationABMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOGBase(on root: SCNNode) {
        if root.childNode(withName: "htFOGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCombinationABMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCombinationABMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCombinationABMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
