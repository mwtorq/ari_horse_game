import SceneKit
import UIKit

/// Soft HT SoftPieSafeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPieSafeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUGBlooms(on: root)
        addDUGStems(on: root)
        addDUGLeaves(on: root)
        addDUGBees(on: root)
        addDUGDew(on: root)
        addDUGGrass(on: root)
        addDUGButterfly(on: root)
        addDUGStone(on: root)
        addDUGSoil(on: root)
        addDUGCloth(on: root)
        addDUGBase(on: root)
        addDUGShadow(on: root)
        polishSoftPieSafeMossCrestMaterials(on: root)
    }

    private static func addDUGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPieSafeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUGStems(on root: SCNNode) {
        if root.childNode(withName: "htDUGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPieSafeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPieSafeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUGBees(on root: SCNNode) {
        if root.childNode(withName: "htDUGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPieSafeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUGDew(on root: SCNNode) {
        if root.childNode(withName: "htDUGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPieSafeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPieSafeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPieSafeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUGStone(on root: SCNNode) {
        if root.childNode(withName: "htDUGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPieSafeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPieSafeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPieSafeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUGBase(on root: SCNNode) {
        if root.childNode(withName: "htDUGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPieSafeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPieSafeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPieSafeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
