import SceneKit
import UIKit

/// Soft HT SoftBitternNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitternNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLGBlooms(on: root)
        addBLGStems(on: root)
        addBLGLeaves(on: root)
        addBLGBees(on: root)
        addBLGDew(on: root)
        addBLGGrass(on: root)
        addBLGButterfly(on: root)
        addBLGStone(on: root)
        addBLGSoil(on: root)
        addBLGCloth(on: root)
        addBLGBase(on: root)
        addBLGShadow(on: root)
        polishSoftBitternNestMossCrestMaterials(on: root)
    }

    private static func addBLGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitternNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLGStems(on root: SCNNode) {
        if root.childNode(withName: "htBLGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitternNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitternNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLGBees(on root: SCNNode) {
        if root.childNode(withName: "htBLGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitternNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLGDew(on root: SCNNode) {
        if root.childNode(withName: "htBLGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitternNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitternNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitternNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLGStone(on root: SCNNode) {
        if root.childNode(withName: "htBLGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitternNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitternNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitternNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLGBase(on root: SCNNode) {
        if root.childNode(withName: "htBLGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitternNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLGShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitternNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitternNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
