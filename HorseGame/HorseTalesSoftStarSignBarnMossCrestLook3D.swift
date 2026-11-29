import SceneKit
import UIKit

/// Soft HT SoftStarSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQNBlooms(on: root)
        addJQNStems(on: root)
        addJQNLeaves(on: root)
        addJQNBees(on: root)
        addJQNDew(on: root)
        addJQNGrass(on: root)
        addJQNButterfly(on: root)
        addJQNStone(on: root)
        addJQNSoil(on: root)
        addJQNCloth(on: root)
        addJQNBase(on: root)
        addJQNShadow(on: root)
        polishSoftStarSignBarnMossCrestMaterials(on: root)
    }

    private static func addJQNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQNStems(on root: SCNNode) {
        if root.childNode(withName: "htJQNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQNBees(on root: SCNNode) {
        if root.childNode(withName: "htJQNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQNDew(on root: SCNNode) {
        if root.childNode(withName: "htJQNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQNStone(on root: SCNNode) {
        if root.childNode(withName: "htJQNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQNBase(on root: SCNNode) {
        if root.childNode(withName: "htJQNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
