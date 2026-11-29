import SceneKit
import UIKit

/// Soft HT SoftHawkBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHawkBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGGBlooms(on: root)
        addDGGStems(on: root)
        addDGGLeaves(on: root)
        addDGGBees(on: root)
        addDGGDew(on: root)
        addDGGGrass(on: root)
        addDGGButterfly(on: root)
        addDGGStone(on: root)
        addDGGSoil(on: root)
        addDGGCloth(on: root)
        addDGGBase(on: root)
        addDGGShadow(on: root)
        polishSoftHawkBoardMossCrestMaterials(on: root)
    }

    private static func addDGGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHawkBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGGStems(on root: SCNNode) {
        if root.childNode(withName: "htDGGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHawkBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHawkBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGGBees(on root: SCNNode) {
        if root.childNode(withName: "htDGGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHawkBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGGDew(on root: SCNNode) {
        if root.childNode(withName: "htDGGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHawkBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHawkBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHawkBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGGStone(on root: SCNNode) {
        if root.childNode(withName: "htDGGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHawkBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHawkBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHawkBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGGBase(on root: SCNNode) {
        if root.childNode(withName: "htDGGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHawkBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHawkBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHawkBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
