import SceneKit
import UIKit

/// Soft HT SoftIndiaStoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIndiaStoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUGBlooms(on: root)
        addCUGStems(on: root)
        addCUGLeaves(on: root)
        addCUGBees(on: root)
        addCUGDew(on: root)
        addCUGGrass(on: root)
        addCUGButterfly(on: root)
        addCUGStone(on: root)
        addCUGSoil(on: root)
        addCUGCloth(on: root)
        addCUGBase(on: root)
        addCUGShadow(on: root)
        polishSoftIndiaStoneMossCrestMaterials(on: root)
    }

    private static func addCUGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIndiaStoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUGStems(on root: SCNNode) {
        if root.childNode(withName: "htCUGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIndiaStoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIndiaStoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUGBees(on root: SCNNode) {
        if root.childNode(withName: "htCUGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIndiaStoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUGDew(on root: SCNNode) {
        if root.childNode(withName: "htCUGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIndiaStoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIndiaStoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIndiaStoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUGStone(on root: SCNNode) {
        if root.childNode(withName: "htCUGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIndiaStoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIndiaStoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIndiaStoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUGBase(on root: SCNNode) {
        if root.childNode(withName: "htCUGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIndiaStoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIndiaStoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIndiaStoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
