import SceneKit
import UIKit

/// Soft HT SoftBoaBootForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoaBootForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAGBlooms(on: root)
        addFAGStems(on: root)
        addFAGLeaves(on: root)
        addFAGBees(on: root)
        addFAGDew(on: root)
        addFAGGrass(on: root)
        addFAGButterfly(on: root)
        addFAGStone(on: root)
        addFAGSoil(on: root)
        addFAGCloth(on: root)
        addFAGBase(on: root)
        addFAGShadow(on: root)
        polishSoftBoaBootForgeMossCrestMaterials(on: root)
    }

    private static func addFAGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoaBootForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAGStems(on root: SCNNode) {
        if root.childNode(withName: "htFAGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoaBootForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoaBootForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAGBees(on root: SCNNode) {
        if root.childNode(withName: "htFAGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoaBootForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAGDew(on root: SCNNode) {
        if root.childNode(withName: "htFAGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoaBootForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoaBootForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoaBootForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAGStone(on root: SCNNode) {
        if root.childNode(withName: "htFAGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoaBootForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBoaBootForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBoaBootForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAGBase(on root: SCNNode) {
        if root.childNode(withName: "htFAGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBoaBootForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBoaBootForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoaBootForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
