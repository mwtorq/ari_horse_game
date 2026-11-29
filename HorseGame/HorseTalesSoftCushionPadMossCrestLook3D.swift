import SceneKit
import UIKit

/// Soft HT SoftCushionPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCushionPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJGBlooms(on: root)
        addCJGStems(on: root)
        addCJGLeaves(on: root)
        addCJGBees(on: root)
        addCJGDew(on: root)
        addCJGGrass(on: root)
        addCJGButterfly(on: root)
        addCJGStone(on: root)
        addCJGSoil(on: root)
        addCJGCloth(on: root)
        addCJGBase(on: root)
        addCJGShadow(on: root)
        polishSoftCushionPadMossCrestMaterials(on: root)
    }

    private static func addCJGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCushionPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJGStems(on root: SCNNode) {
        if root.childNode(withName: "htCJGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCushionPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCushionPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJGBees(on root: SCNNode) {
        if root.childNode(withName: "htCJGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCushionPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJGDew(on root: SCNNode) {
        if root.childNode(withName: "htCJGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCushionPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCushionPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCushionPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJGStone(on root: SCNNode) {
        if root.childNode(withName: "htCJGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCushionPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCushionPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCushionPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJGBase(on root: SCNNode) {
        if root.childNode(withName: "htCJGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCushionPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCushionPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCushionPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
