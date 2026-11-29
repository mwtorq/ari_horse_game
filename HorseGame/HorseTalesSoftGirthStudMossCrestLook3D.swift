import SceneKit
import UIKit

/// Soft HT SoftGirthStudMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthStudMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWGBlooms(on: root)
        addHWGStems(on: root)
        addHWGLeaves(on: root)
        addHWGBees(on: root)
        addHWGDew(on: root)
        addHWGGrass(on: root)
        addHWGButterfly(on: root)
        addHWGStone(on: root)
        addHWGSoil(on: root)
        addHWGCloth(on: root)
        addHWGBase(on: root)
        addHWGShadow(on: root)
        polishSoftGirthStudMossCrestMaterials(on: root)
    }

    private static func addHWGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthStudMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWGStems(on root: SCNNode) {
        if root.childNode(withName: "htHWGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthStudMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthStudMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWGBees(on root: SCNNode) {
        if root.childNode(withName: "htHWGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthStudMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWGDew(on root: SCNNode) {
        if root.childNode(withName: "htHWGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthStudMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthStudMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthStudMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWGStone(on root: SCNNode) {
        if root.childNode(withName: "htHWGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthStudMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthStudMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthStudMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWGBase(on root: SCNNode) {
        if root.childNode(withName: "htHWGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthStudMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthStudMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthStudMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
