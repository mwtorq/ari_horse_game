import SceneKit
import UIKit

/// Soft HT SoftExitSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExitSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBGBlooms(on: root)
        addEBGStems(on: root)
        addEBGLeaves(on: root)
        addEBGBees(on: root)
        addEBGDew(on: root)
        addEBGGrass(on: root)
        addEBGButterfly(on: root)
        addEBGStone(on: root)
        addEBGSoil(on: root)
        addEBGCloth(on: root)
        addEBGBase(on: root)
        addEBGShadow(on: root)
        polishSoftExitSignMossCrestMaterials(on: root)
    }

    private static func addEBGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softExitSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBGStems(on root: SCNNode) {
        if root.childNode(withName: "htEBGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softExitSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softExitSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBGBees(on root: SCNNode) {
        if root.childNode(withName: "htEBGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softExitSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBGDew(on root: SCNNode) {
        if root.childNode(withName: "htEBGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softExitSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softExitSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softExitSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBGStone(on root: SCNNode) {
        if root.childNode(withName: "htEBGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softExitSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExitSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExitSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBGBase(on root: SCNNode) {
        if root.childNode(withName: "htEBGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExitSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExitSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExitSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
