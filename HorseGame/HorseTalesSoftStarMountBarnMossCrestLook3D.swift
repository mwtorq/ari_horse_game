import SceneKit
import UIKit

/// Soft HT SoftStarMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQVBlooms(on: root)
        addJQVStems(on: root)
        addJQVLeaves(on: root)
        addJQVBees(on: root)
        addJQVDew(on: root)
        addJQVGrass(on: root)
        addJQVButterfly(on: root)
        addJQVStone(on: root)
        addJQVSoil(on: root)
        addJQVCloth(on: root)
        addJQVBase(on: root)
        addJQVShadow(on: root)
        polishSoftStarMountBarnMossCrestMaterials(on: root)
    }

    private static func addJQVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQVStems(on root: SCNNode) {
        if root.childNode(withName: "htJQVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQVBees(on root: SCNNode) {
        if root.childNode(withName: "htJQVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQVDew(on root: SCNNode) {
        if root.childNode(withName: "htJQVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQVStone(on root: SCNNode) {
        if root.childNode(withName: "htJQVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQVBase(on root: SCNNode) {
        if root.childNode(withName: "htJQVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
