import SceneKit
import UIKit

/// Soft HT SoftStarGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQBBlooms(on: root)
        addJQBStems(on: root)
        addJQBLeaves(on: root)
        addJQBBees(on: root)
        addJQBDew(on: root)
        addJQBGrass(on: root)
        addJQBButterfly(on: root)
        addJQBStone(on: root)
        addJQBSoil(on: root)
        addJQBCloth(on: root)
        addJQBBase(on: root)
        addJQBShadow(on: root)
        polishSoftStarGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJQBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQBStems(on root: SCNNode) {
        if root.childNode(withName: "htJQBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQBBees(on root: SCNNode) {
        if root.childNode(withName: "htJQBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQBDew(on root: SCNNode) {
        if root.childNode(withName: "htJQBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQBStone(on root: SCNNode) {
        if root.childNode(withName: "htJQBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQBBase(on root: SCNNode) {
        if root.childNode(withName: "htJQBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
