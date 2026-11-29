import SceneKit
import UIKit

/// Soft HT SoftSprocketSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSprocketSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCABlooms(on: root)
        addCCAStems(on: root)
        addCCALeaves(on: root)
        addCCABees(on: root)
        addCCADew(on: root)
        addCCAGrass(on: root)
        addCCAButterfly(on: root)
        addCCAStone(on: root)
        addCCASoil(on: root)
        addCCACloth(on: root)
        addCCABase(on: root)
        addCCAShadow(on: root)
        polishSoftSprocketSetMossCrestMaterials(on: root)
    }

    private static func addCCABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSprocketSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCAStems(on root: SCNNode) {
        if root.childNode(withName: "htCCAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSprocketSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSprocketSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCABees(on root: SCNNode) {
        if root.childNode(withName: "htCCABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSprocketSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCADew(on root: SCNNode) {
        if root.childNode(withName: "htCCADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSprocketSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSprocketSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSprocketSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCAStone(on root: SCNNode) {
        if root.childNode(withName: "htCCAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSprocketSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCASoil(on root: SCNNode) {
        if root.childNode(withName: "htCCASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSprocketSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCACloth(on root: SCNNode) {
        if root.childNode(withName: "htCCACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSprocketSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCABase(on root: SCNNode) {
        if root.childNode(withName: "htCCABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSprocketSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSprocketSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSprocketSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
