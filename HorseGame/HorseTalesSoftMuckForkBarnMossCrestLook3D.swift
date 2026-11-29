import SceneKit
import UIKit

/// Soft HT SoftMuckForkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMuckForkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQGBlooms(on: root)
        addFQGStems(on: root)
        addFQGLeaves(on: root)
        addFQGBees(on: root)
        addFQGDew(on: root)
        addFQGGrass(on: root)
        addFQGButterfly(on: root)
        addFQGStone(on: root)
        addFQGSoil(on: root)
        addFQGCloth(on: root)
        addFQGBase(on: root)
        addFQGShadow(on: root)
        polishSoftMuckForkBarnMossCrestMaterials(on: root)
    }

    private static func addFQGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMuckForkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQGStems(on root: SCNNode) {
        if root.childNode(withName: "htFQGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMuckForkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMuckForkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQGBees(on root: SCNNode) {
        if root.childNode(withName: "htFQGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMuckForkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQGDew(on root: SCNNode) {
        if root.childNode(withName: "htFQGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMuckForkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMuckForkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMuckForkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQGStone(on root: SCNNode) {
        if root.childNode(withName: "htFQGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMuckForkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMuckForkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMuckForkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQGBase(on root: SCNNode) {
        if root.childNode(withName: "htFQGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMuckForkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMuckForkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMuckForkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
