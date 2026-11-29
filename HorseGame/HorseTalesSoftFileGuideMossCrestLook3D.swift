import SceneKit
import UIKit

/// Soft HT SoftFileGuideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFileGuideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKGBlooms(on: root)
        addDKGStems(on: root)
        addDKGLeaves(on: root)
        addDKGBees(on: root)
        addDKGDew(on: root)
        addDKGGrass(on: root)
        addDKGButterfly(on: root)
        addDKGStone(on: root)
        addDKGSoil(on: root)
        addDKGCloth(on: root)
        addDKGBase(on: root)
        addDKGShadow(on: root)
        polishSoftFileGuideMossCrestMaterials(on: root)
    }

    private static func addDKGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFileGuideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKGStems(on root: SCNNode) {
        if root.childNode(withName: "htDKGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFileGuideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFileGuideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKGBees(on root: SCNNode) {
        if root.childNode(withName: "htDKGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFileGuideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKGDew(on root: SCNNode) {
        if root.childNode(withName: "htDKGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFileGuideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFileGuideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFileGuideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKGStone(on root: SCNNode) {
        if root.childNode(withName: "htDKGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFileGuideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFileGuideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFileGuideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKGBase(on root: SCNNode) {
        if root.childNode(withName: "htDKGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFileGuideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFileGuideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFileGuideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
