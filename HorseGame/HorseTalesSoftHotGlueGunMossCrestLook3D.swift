import SceneKit
import UIKit

/// Soft HT SoftHotGlueGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHotGlueGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFYBlooms(on: root)
        addDFYStems(on: root)
        addDFYLeaves(on: root)
        addDFYBees(on: root)
        addDFYDew(on: root)
        addDFYGrass(on: root)
        addDFYButterfly(on: root)
        addDFYStone(on: root)
        addDFYSoil(on: root)
        addDFYCloth(on: root)
        addDFYBase(on: root)
        addDFYShadow(on: root)
        polishSoftHotGlueGunMossCrestMaterials(on: root)
    }

    private static func addDFYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHotGlueGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFYStems(on root: SCNNode) {
        if root.childNode(withName: "htDFYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHotGlueGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHotGlueGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFYBees(on root: SCNNode) {
        if root.childNode(withName: "htDFYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHotGlueGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFYDew(on root: SCNNode) {
        if root.childNode(withName: "htDFYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHotGlueGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHotGlueGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHotGlueGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFYStone(on root: SCNNode) {
        if root.childNode(withName: "htDFYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHotGlueGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHotGlueGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHotGlueGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFYBase(on root: SCNNode) {
        if root.childNode(withName: "htDFYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHotGlueGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHotGlueGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHotGlueGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
