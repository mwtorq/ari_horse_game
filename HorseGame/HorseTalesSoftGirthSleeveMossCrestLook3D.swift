import SceneKit
import UIKit

/// Soft HT SoftGirthSleeveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthSleeveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBGBlooms(on: root)
        addBBGStems(on: root)
        addBBGLeaves(on: root)
        addBBGBees(on: root)
        addBBGDew(on: root)
        addBBGGrass(on: root)
        addBBGButterfly(on: root)
        addBBGStone(on: root)
        addBBGSoil(on: root)
        addBBGCloth(on: root)
        addBBGBase(on: root)
        addBBGShadow(on: root)
        polishSoftGirthSleeveMossCrestMaterials(on: root)
    }

    private static func addBBGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthSleeveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBGStems(on root: SCNNode) {
        if root.childNode(withName: "htBBGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthSleeveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthSleeveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBGBees(on root: SCNNode) {
        if root.childNode(withName: "htBBGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthSleeveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBGDew(on root: SCNNode) {
        if root.childNode(withName: "htBBGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthSleeveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthSleeveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthSleeveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBGStone(on root: SCNNode) {
        if root.childNode(withName: "htBBGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthSleeveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthSleeveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthSleeveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBGBase(on root: SCNNode) {
        if root.childNode(withName: "htBBGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthSleeveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthSleeveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthSleeveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
