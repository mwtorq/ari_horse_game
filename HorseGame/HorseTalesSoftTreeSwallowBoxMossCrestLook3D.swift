import SceneKit
import UIKit

/// Soft HT SoftTreeSwallowBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreeSwallowBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSGBlooms(on: root)
        addDSGStems(on: root)
        addDSGLeaves(on: root)
        addDSGBees(on: root)
        addDSGDew(on: root)
        addDSGGrass(on: root)
        addDSGButterfly(on: root)
        addDSGStone(on: root)
        addDSGSoil(on: root)
        addDSGCloth(on: root)
        addDSGBase(on: root)
        addDSGShadow(on: root)
        polishSoftTreeSwallowBoxMossCrestMaterials(on: root)
    }

    private static func addDSGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreeSwallowBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSGStems(on root: SCNNode) {
        if root.childNode(withName: "htDSGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreeSwallowBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreeSwallowBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSGBees(on root: SCNNode) {
        if root.childNode(withName: "htDSGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreeSwallowBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSGDew(on root: SCNNode) {
        if root.childNode(withName: "htDSGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreeSwallowBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreeSwallowBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreeSwallowBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSGStone(on root: SCNNode) {
        if root.childNode(withName: "htDSGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreeSwallowBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreeSwallowBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreeSwallowBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSGBase(on root: SCNNode) {
        if root.childNode(withName: "htDSGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreeSwallowBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreeSwallowBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreeSwallowBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
