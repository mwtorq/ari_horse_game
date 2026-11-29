import SceneKit
import UIKit

/// Soft HT SoftBridleBagShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleBagShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTHBlooms(on: root)
        addFTHStems(on: root)
        addFTHLeaves(on: root)
        addFTHBees(on: root)
        addFTHDew(on: root)
        addFTHGrass(on: root)
        addFTHButterfly(on: root)
        addFTHStone(on: root)
        addFTHSoil(on: root)
        addFTHCloth(on: root)
        addFTHBase(on: root)
        addFTHShadow(on: root)
        polishSoftBridleBagShowMossCrestMaterials(on: root)
    }

    private static func addFTHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleBagShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTHStems(on root: SCNNode) {
        if root.childNode(withName: "htFTHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleBagShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleBagShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTHBees(on root: SCNNode) {
        if root.childNode(withName: "htFTHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleBagShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTHDew(on root: SCNNode) {
        if root.childNode(withName: "htFTHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleBagShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleBagShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleBagShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTHStone(on root: SCNNode) {
        if root.childNode(withName: "htFTHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleBagShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleBagShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleBagShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTHBase(on root: SCNNode) {
        if root.childNode(withName: "htFTHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleBagShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleBagShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleBagShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
