import SceneKit
import UIKit

/// Soft HT SoftStarPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQZBlooms(on: root)
        addJQZStems(on: root)
        addJQZLeaves(on: root)
        addJQZBees(on: root)
        addJQZDew(on: root)
        addJQZGrass(on: root)
        addJQZButterfly(on: root)
        addJQZStone(on: root)
        addJQZSoil(on: root)
        addJQZCloth(on: root)
        addJQZBase(on: root)
        addJQZShadow(on: root)
        polishSoftStarPinBarnMossCrestMaterials(on: root)
    }

    private static func addJQZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQZStems(on root: SCNNode) {
        if root.childNode(withName: "htJQZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQZBees(on root: SCNNode) {
        if root.childNode(withName: "htJQZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQZDew(on root: SCNNode) {
        if root.childNode(withName: "htJQZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQZStone(on root: SCNNode) {
        if root.childNode(withName: "htJQZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQZBase(on root: SCNNode) {
        if root.childNode(withName: "htJQZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
