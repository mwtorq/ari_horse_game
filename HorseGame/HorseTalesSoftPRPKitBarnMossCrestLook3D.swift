import SceneKit
import UIKit

/// Soft HT SoftPRPKitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPRPKitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHYBlooms(on: root)
        addGHYStems(on: root)
        addGHYLeaves(on: root)
        addGHYBees(on: root)
        addGHYDew(on: root)
        addGHYGrass(on: root)
        addGHYButterfly(on: root)
        addGHYStone(on: root)
        addGHYSoil(on: root)
        addGHYCloth(on: root)
        addGHYBase(on: root)
        addGHYShadow(on: root)
        polishSoftPRPKitBarnMossCrestMaterials(on: root)
    }

    private static func addGHYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPRPKitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHYStems(on root: SCNNode) {
        if root.childNode(withName: "htGHYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPRPKitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPRPKitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHYBees(on root: SCNNode) {
        if root.childNode(withName: "htGHYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPRPKitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHYDew(on root: SCNNode) {
        if root.childNode(withName: "htGHYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPRPKitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPRPKitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPRPKitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHYStone(on root: SCNNode) {
        if root.childNode(withName: "htGHYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPRPKitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPRPKitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPRPKitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHYBase(on root: SCNNode) {
        if root.childNode(withName: "htGHYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPRPKitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPRPKitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPRPKitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
