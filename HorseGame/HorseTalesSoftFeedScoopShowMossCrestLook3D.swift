import SceneKit
import UIKit

/// Soft HT SoftFeedScoopShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedScoopShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTYBlooms(on: root)
        addFTYStems(on: root)
        addFTYLeaves(on: root)
        addFTYBees(on: root)
        addFTYDew(on: root)
        addFTYGrass(on: root)
        addFTYButterfly(on: root)
        addFTYStone(on: root)
        addFTYSoil(on: root)
        addFTYCloth(on: root)
        addFTYBase(on: root)
        addFTYShadow(on: root)
        polishSoftFeedScoopShowMossCrestMaterials(on: root)
    }

    private static func addFTYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedScoopShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTYStems(on root: SCNNode) {
        if root.childNode(withName: "htFTYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedScoopShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedScoopShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTYBees(on root: SCNNode) {
        if root.childNode(withName: "htFTYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedScoopShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTYDew(on root: SCNNode) {
        if root.childNode(withName: "htFTYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedScoopShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedScoopShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedScoopShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTYStone(on root: SCNNode) {
        if root.childNode(withName: "htFTYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedScoopShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedScoopShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedScoopShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTYBase(on root: SCNNode) {
        if root.childNode(withName: "htFTYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedScoopShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedScoopShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedScoopShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
