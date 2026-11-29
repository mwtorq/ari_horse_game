import SceneKit
import UIKit

/// Soft HT SoftStarClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQXBlooms(on: root)
        addJQXStems(on: root)
        addJQXLeaves(on: root)
        addJQXBees(on: root)
        addJQXDew(on: root)
        addJQXGrass(on: root)
        addJQXButterfly(on: root)
        addJQXStone(on: root)
        addJQXSoil(on: root)
        addJQXCloth(on: root)
        addJQXBase(on: root)
        addJQXShadow(on: root)
        polishSoftStarClipBarnMossCrestMaterials(on: root)
    }

    private static func addJQXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQXStems(on root: SCNNode) {
        if root.childNode(withName: "htJQXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQXBees(on root: SCNNode) {
        if root.childNode(withName: "htJQXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQXDew(on root: SCNNode) {
        if root.childNode(withName: "htJQXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQXStone(on root: SCNNode) {
        if root.childNode(withName: "htJQXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQXBase(on root: SCNNode) {
        if root.childNode(withName: "htJQXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
