import SceneKit
import UIKit

/// Soft HT SoftCoreGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXLBlooms(on: root)
        addJXLStems(on: root)
        addJXLLeaves(on: root)
        addJXLBees(on: root)
        addJXLDew(on: root)
        addJXLGrass(on: root)
        addJXLButterfly(on: root)
        addJXLStone(on: root)
        addJXLSoil(on: root)
        addJXLCloth(on: root)
        addJXLBase(on: root)
        addJXLShadow(on: root)
        polishSoftCoreGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJXLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXLStems(on root: SCNNode) {
        if root.childNode(withName: "htJXLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXLBees(on root: SCNNode) {
        if root.childNode(withName: "htJXLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXLDew(on root: SCNNode) {
        if root.childNode(withName: "htJXLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXLStone(on root: SCNNode) {
        if root.childNode(withName: "htJXLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXLBase(on root: SCNNode) {
        if root.childNode(withName: "htJXLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
