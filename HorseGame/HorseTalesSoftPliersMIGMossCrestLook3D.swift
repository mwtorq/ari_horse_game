import SceneKit
import UIKit

/// Soft HT SoftPliersMIGMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPliersMIGMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKGBlooms(on: root)
        addEKGStems(on: root)
        addEKGLeaves(on: root)
        addEKGBees(on: root)
        addEKGDew(on: root)
        addEKGGrass(on: root)
        addEKGButterfly(on: root)
        addEKGStone(on: root)
        addEKGSoil(on: root)
        addEKGCloth(on: root)
        addEKGBase(on: root)
        addEKGShadow(on: root)
        polishSoftPliersMIGMossCrestMaterials(on: root)
    }

    private static func addEKGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPliersMIGMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKGStems(on root: SCNNode) {
        if root.childNode(withName: "htEKGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPliersMIGMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPliersMIGMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKGBees(on root: SCNNode) {
        if root.childNode(withName: "htEKGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPliersMIGMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKGDew(on root: SCNNode) {
        if root.childNode(withName: "htEKGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPliersMIGMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPliersMIGMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPliersMIGMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKGStone(on root: SCNNode) {
        if root.childNode(withName: "htEKGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPliersMIGMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPliersMIGMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPliersMIGMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKGBase(on root: SCNNode) {
        if root.childNode(withName: "htEKGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPliersMIGMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPliersMIGMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPliersMIGMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
