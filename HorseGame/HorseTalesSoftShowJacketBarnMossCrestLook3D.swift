import SceneKit
import UIKit

/// Soft HT SoftShowJacketBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShowJacketBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKZBlooms(on: root)
        addFKZStems(on: root)
        addFKZLeaves(on: root)
        addFKZBees(on: root)
        addFKZDew(on: root)
        addFKZGrass(on: root)
        addFKZButterfly(on: root)
        addFKZStone(on: root)
        addFKZSoil(on: root)
        addFKZCloth(on: root)
        addFKZBase(on: root)
        addFKZShadow(on: root)
        polishSoftShowJacketBarnMossCrestMaterials(on: root)
    }

    private static func addFKZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShowJacketBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKZStems(on root: SCNNode) {
        if root.childNode(withName: "htFKZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShowJacketBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShowJacketBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKZBees(on root: SCNNode) {
        if root.childNode(withName: "htFKZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShowJacketBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKZDew(on root: SCNNode) {
        if root.childNode(withName: "htFKZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShowJacketBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShowJacketBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShowJacketBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKZStone(on root: SCNNode) {
        if root.childNode(withName: "htFKZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShowJacketBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowJacketBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowJacketBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKZBase(on root: SCNNode) {
        if root.childNode(withName: "htFKZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowJacketBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowJacketBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShowJacketBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
