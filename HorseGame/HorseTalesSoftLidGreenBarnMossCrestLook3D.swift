import SceneKit
import UIKit

/// Soft HT SoftLidGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZXBlooms(on: root)
        addJZXStems(on: root)
        addJZXLeaves(on: root)
        addJZXBees(on: root)
        addJZXDew(on: root)
        addJZXGrass(on: root)
        addJZXButterfly(on: root)
        addJZXStone(on: root)
        addJZXSoil(on: root)
        addJZXCloth(on: root)
        addJZXBase(on: root)
        addJZXShadow(on: root)
        polishSoftLidGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJZXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZXStems(on root: SCNNode) {
        if root.childNode(withName: "htJZXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZXBees(on root: SCNNode) {
        if root.childNode(withName: "htJZXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZXDew(on root: SCNNode) {
        if root.childNode(withName: "htJZXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZXStone(on root: SCNNode) {
        if root.childNode(withName: "htJZXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZXBase(on root: SCNNode) {
        if root.childNode(withName: "htJZXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
