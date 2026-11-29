import SceneKit
import UIKit

/// Soft HT SoftBreakawayHalterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreakawayHalterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZJBlooms(on: root)
        addFZJStems(on: root)
        addFZJLeaves(on: root)
        addFZJBees(on: root)
        addFZJDew(on: root)
        addFZJGrass(on: root)
        addFZJButterfly(on: root)
        addFZJStone(on: root)
        addFZJSoil(on: root)
        addFZJCloth(on: root)
        addFZJBase(on: root)
        addFZJShadow(on: root)
        polishSoftBreakawayHalterMossCrestMaterials(on: root)
    }

    private static func addFZJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreakawayHalterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZJStems(on root: SCNNode) {
        if root.childNode(withName: "htFZJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreakawayHalterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreakawayHalterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZJBees(on root: SCNNode) {
        if root.childNode(withName: "htFZJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreakawayHalterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZJDew(on root: SCNNode) {
        if root.childNode(withName: "htFZJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreakawayHalterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreakawayHalterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreakawayHalterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZJStone(on root: SCNNode) {
        if root.childNode(withName: "htFZJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreakawayHalterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreakawayHalterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreakawayHalterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZJBase(on root: SCNNode) {
        if root.childNode(withName: "htFZJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreakawayHalterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreakawayHalterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreakawayHalterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
