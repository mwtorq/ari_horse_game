import SceneKit
import UIKit

/// Soft HT SoftHoleSawBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoleSawBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVGBlooms(on: root)
        addEVGStems(on: root)
        addEVGLeaves(on: root)
        addEVGBees(on: root)
        addEVGDew(on: root)
        addEVGGrass(on: root)
        addEVGButterfly(on: root)
        addEVGStone(on: root)
        addEVGSoil(on: root)
        addEVGCloth(on: root)
        addEVGBase(on: root)
        addEVGShadow(on: root)
        polishSoftHoleSawBodyMossCrestMaterials(on: root)
    }

    private static func addEVGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoleSawBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVGStems(on root: SCNNode) {
        if root.childNode(withName: "htEVGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoleSawBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoleSawBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVGBees(on root: SCNNode) {
        if root.childNode(withName: "htEVGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoleSawBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVGDew(on root: SCNNode) {
        if root.childNode(withName: "htEVGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoleSawBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoleSawBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoleSawBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVGStone(on root: SCNNode) {
        if root.childNode(withName: "htEVGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoleSawBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoleSawBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoleSawBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVGBase(on root: SCNNode) {
        if root.childNode(withName: "htEVGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoleSawBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoleSawBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoleSawBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
