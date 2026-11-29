import SceneKit
import UIKit

/// Soft HT SoftCrownShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGPBlooms(on: root)
        addJGPStems(on: root)
        addJGPLeaves(on: root)
        addJGPBees(on: root)
        addJGPDew(on: root)
        addJGPGrass(on: root)
        addJGPButterfly(on: root)
        addJGPStone(on: root)
        addJGPSoil(on: root)
        addJGPCloth(on: root)
        addJGPBase(on: root)
        addJGPShadow(on: root)
        polishSoftCrownShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJGPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGPStems(on root: SCNNode) {
        if root.childNode(withName: "htJGPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGPBees(on root: SCNNode) {
        if root.childNode(withName: "htJGPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGPDew(on root: SCNNode) {
        if root.childNode(withName: "htJGPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGPStone(on root: SCNNode) {
        if root.childNode(withName: "htJGPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGPBase(on root: SCNNode) {
        if root.childNode(withName: "htJGPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
