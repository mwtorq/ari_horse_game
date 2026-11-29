import SceneKit
import UIKit

/// Soft HT SoftFencepostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFencepostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOquBlooms(on: root)
        addOquStems(on: root)
        addOquLeaves(on: root)
        addOquBees(on: root)
        addOquDew(on: root)
        addOquGrass(on: root)
        addOquButterfly(on: root)
        addOquStone(on: root)
        addOquSoil(on: root)
        addOquCloth(on: root)
        addOquBase(on: root)
        addOquShadow(on: root)
        polishSoftFencepostMossCrestMaterials(on: root)
    }

    private static func addOquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFencepostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOquStems(on root: SCNNode) {
        if root.childNode(withName: "htOquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFencepostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFencepostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOquBees(on root: SCNNode) {
        if root.childNode(withName: "htOquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFencepostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOquDew(on root: SCNNode) {
        if root.childNode(withName: "htOquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFencepostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOquGrass(on root: SCNNode) {
        if root.childNode(withName: "htOquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFencepostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFencepostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOquStone(on root: SCNNode) {
        if root.childNode(withName: "htOquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFencepostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOquSoil(on root: SCNNode) {
        if root.childNode(withName: "htOquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencepostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOquCloth(on root: SCNNode) {
        if root.childNode(withName: "htOquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencepostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOquBase(on root: SCNNode) {
        if root.childNode(withName: "htOquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencepostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOquShadow(on root: SCNNode) {
        if root.childNode(withName: "htOquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOquShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencepostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFencepostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
