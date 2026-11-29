import SceneKit
import UIKit

/// Soft HT SoftViewBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftViewBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMGBlooms(on: root)
        addCMGStems(on: root)
        addCMGLeaves(on: root)
        addCMGBees(on: root)
        addCMGDew(on: root)
        addCMGGrass(on: root)
        addCMGButterfly(on: root)
        addCMGStone(on: root)
        addCMGSoil(on: root)
        addCMGCloth(on: root)
        addCMGBase(on: root)
        addCMGShadow(on: root)
        polishSoftViewBoxMossCrestMaterials(on: root)
    }

    private static func addCMGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softViewBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMGStems(on root: SCNNode) {
        if root.childNode(withName: "htCMGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softViewBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softViewBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMGBees(on root: SCNNode) {
        if root.childNode(withName: "htCMGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softViewBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMGDew(on root: SCNNode) {
        if root.childNode(withName: "htCMGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softViewBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softViewBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softViewBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMGStone(on root: SCNNode) {
        if root.childNode(withName: "htCMGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softViewBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softViewBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softViewBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMGBase(on root: SCNNode) {
        if root.childNode(withName: "htCMGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softViewBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softViewBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftViewBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
