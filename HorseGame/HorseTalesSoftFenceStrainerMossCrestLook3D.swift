import SceneKit
import UIKit

/// Soft HT SoftFenceStrainerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceStrainerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWGBlooms(on: root)
        addGWGStems(on: root)
        addGWGLeaves(on: root)
        addGWGBees(on: root)
        addGWGDew(on: root)
        addGWGGrass(on: root)
        addGWGButterfly(on: root)
        addGWGStone(on: root)
        addGWGSoil(on: root)
        addGWGCloth(on: root)
        addGWGBase(on: root)
        addGWGShadow(on: root)
        polishSoftFenceStrainerMossCrestMaterials(on: root)
    }

    private static func addGWGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceStrainerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWGStems(on root: SCNNode) {
        if root.childNode(withName: "htGWGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceStrainerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceStrainerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWGBees(on root: SCNNode) {
        if root.childNode(withName: "htGWGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceStrainerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWGDew(on root: SCNNode) {
        if root.childNode(withName: "htGWGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceStrainerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceStrainerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceStrainerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWGStone(on root: SCNNode) {
        if root.childNode(withName: "htGWGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceStrainerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceStrainerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceStrainerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWGBase(on root: SCNNode) {
        if root.childNode(withName: "htGWGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceStrainerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFenceStrainerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceStrainerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
