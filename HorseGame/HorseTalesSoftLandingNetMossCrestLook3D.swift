import SceneKit
import UIKit

/// Soft HT SoftLandingNetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLandingNetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNmyBlooms(on: root)
        addNmyStems(on: root)
        addNmyLeaves(on: root)
        addNmyBees(on: root)
        addNmyDew(on: root)
        addNmyGrass(on: root)
        addNmyButterfly(on: root)
        addNmyStone(on: root)
        addNmySoil(on: root)
        addNmyCloth(on: root)
        addNmyBase(on: root)
        addNmyShadow(on: root)
        polishSoftLandingNetMossCrestMaterials(on: root)
    }

    private static func addNmyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNmyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLandingNetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmyStems(on root: SCNNode) {
        if root.childNode(withName: "htNmyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLandingNetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNmyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNmyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLandingNetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNmyBees(on root: SCNNode) {
        if root.childNode(withName: "htNmyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLandingNetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmyDew(on root: SCNNode) {
        if root.childNode(withName: "htNmyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLandingNetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNmyGrass(on root: SCNNode) {
        if root.childNode(withName: "htNmyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLandingNetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNmyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNmyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLandingNetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmyStone(on root: SCNNode) {
        if root.childNode(withName: "htNmyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLandingNetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNmySoil(on root: SCNNode) {
        if root.childNode(withName: "htNmySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLandingNetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmyCloth(on root: SCNNode) {
        if root.childNode(withName: "htNmyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLandingNetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmyBase(on root: SCNNode) {
        if root.childNode(withName: "htNmyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLandingNetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmyShadow(on root: SCNNode) {
        if root.childNode(withName: "htNmyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLandingNetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLandingNetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
