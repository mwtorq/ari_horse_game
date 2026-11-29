import SceneKit
import UIKit

/// Soft HT SoftTurkeyRoostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurkeyRoostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNGBlooms(on: root)
        addBNGStems(on: root)
        addBNGLeaves(on: root)
        addBNGBees(on: root)
        addBNGDew(on: root)
        addBNGGrass(on: root)
        addBNGButterfly(on: root)
        addBNGStone(on: root)
        addBNGSoil(on: root)
        addBNGCloth(on: root)
        addBNGBase(on: root)
        addBNGShadow(on: root)
        polishSoftTurkeyRoostMossCrestMaterials(on: root)
    }

    private static func addBNGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurkeyRoostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNGStems(on root: SCNNode) {
        if root.childNode(withName: "htBNGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurkeyRoostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurkeyRoostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNGBees(on root: SCNNode) {
        if root.childNode(withName: "htBNGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurkeyRoostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNGDew(on root: SCNNode) {
        if root.childNode(withName: "htBNGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurkeyRoostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurkeyRoostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurkeyRoostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNGStone(on root: SCNNode) {
        if root.childNode(withName: "htBNGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurkeyRoostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurkeyRoostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurkeyRoostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNGBase(on root: SCNNode) {
        if root.childNode(withName: "htBNGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurkeyRoostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurkeyRoostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurkeyRoostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
