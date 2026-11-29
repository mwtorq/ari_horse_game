import SceneKit
import UIKit

/// Soft HT SoftFenceBoardBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceBoardBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXGBlooms(on: root)
        addFXGStems(on: root)
        addFXGLeaves(on: root)
        addFXGBees(on: root)
        addFXGDew(on: root)
        addFXGGrass(on: root)
        addFXGButterfly(on: root)
        addFXGStone(on: root)
        addFXGSoil(on: root)
        addFXGCloth(on: root)
        addFXGBase(on: root)
        addFXGShadow(on: root)
        polishSoftFenceBoardBarnMossCrestMaterials(on: root)
    }

    private static func addFXGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceBoardBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXGStems(on root: SCNNode) {
        if root.childNode(withName: "htFXGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceBoardBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceBoardBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXGBees(on root: SCNNode) {
        if root.childNode(withName: "htFXGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceBoardBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXGDew(on root: SCNNode) {
        if root.childNode(withName: "htFXGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceBoardBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceBoardBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceBoardBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXGStone(on root: SCNNode) {
        if root.childNode(withName: "htFXGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceBoardBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceBoardBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceBoardBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXGBase(on root: SCNNode) {
        if root.childNode(withName: "htFXGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceBoardBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceBoardBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceBoardBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
