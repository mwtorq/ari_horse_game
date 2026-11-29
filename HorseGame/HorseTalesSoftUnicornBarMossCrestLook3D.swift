import SceneKit
import UIKit

/// Soft HT SoftUnicornBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUnicornBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXGBlooms(on: root)
        addBXGStems(on: root)
        addBXGLeaves(on: root)
        addBXGBees(on: root)
        addBXGDew(on: root)
        addBXGGrass(on: root)
        addBXGButterfly(on: root)
        addBXGStone(on: root)
        addBXGSoil(on: root)
        addBXGCloth(on: root)
        addBXGBase(on: root)
        addBXGShadow(on: root)
        polishSoftUnicornBarMossCrestMaterials(on: root)
    }

    private static func addBXGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softUnicornBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXGStems(on root: SCNNode) {
        if root.childNode(withName: "htBXGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softUnicornBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softUnicornBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXGBees(on root: SCNNode) {
        if root.childNode(withName: "htBXGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softUnicornBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXGDew(on root: SCNNode) {
        if root.childNode(withName: "htBXGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softUnicornBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softUnicornBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softUnicornBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXGStone(on root: SCNNode) {
        if root.childNode(withName: "htBXGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softUnicornBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softUnicornBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softUnicornBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXGBase(on root: SCNNode) {
        if root.childNode(withName: "htBXGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softUnicornBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softUnicornBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUnicornBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
