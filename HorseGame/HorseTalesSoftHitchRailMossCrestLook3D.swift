import SceneKit
import UIKit

/// Soft HT SoftHitchRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHitchRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQquBlooms(on: root)
        addQquStems(on: root)
        addQquLeaves(on: root)
        addQquBees(on: root)
        addQquDew(on: root)
        addQquGrass(on: root)
        addQquButterfly(on: root)
        addQquStone(on: root)
        addQquSoil(on: root)
        addQquCloth(on: root)
        addQquBase(on: root)
        addQquShadow(on: root)
        polishSoftHitchRailMossCrestMaterials(on: root)
    }

    private static func addQquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHitchRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQquStems(on root: SCNNode) {
        if root.childNode(withName: "htQquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHitchRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHitchRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQquBees(on root: SCNNode) {
        if root.childNode(withName: "htQquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHitchRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQquDew(on root: SCNNode) {
        if root.childNode(withName: "htQquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHitchRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQquGrass(on root: SCNNode) {
        if root.childNode(withName: "htQquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHitchRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHitchRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQquStone(on root: SCNNode) {
        if root.childNode(withName: "htQquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHitchRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQquSoil(on root: SCNNode) {
        if root.childNode(withName: "htQquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHitchRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQquCloth(on root: SCNNode) {
        if root.childNode(withName: "htQquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHitchRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQquBase(on root: SCNNode) {
        if root.childNode(withName: "htQquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHitchRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQquShadow(on root: SCNNode) {
        if root.childNode(withName: "htQquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQquShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHitchRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHitchRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
