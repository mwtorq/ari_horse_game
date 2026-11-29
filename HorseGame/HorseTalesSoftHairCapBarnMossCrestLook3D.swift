import SceneKit
import UIKit

/// Soft HT SoftHairCapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHairCapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGJBlooms(on: root)
        addGGJStems(on: root)
        addGGJLeaves(on: root)
        addGGJBees(on: root)
        addGGJDew(on: root)
        addGGJGrass(on: root)
        addGGJButterfly(on: root)
        addGGJStone(on: root)
        addGGJSoil(on: root)
        addGGJCloth(on: root)
        addGGJBase(on: root)
        addGGJShadow(on: root)
        polishSoftHairCapBarnMossCrestMaterials(on: root)
    }

    private static func addGGJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHairCapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGJStems(on root: SCNNode) {
        if root.childNode(withName: "htGGJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHairCapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHairCapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGJBees(on root: SCNNode) {
        if root.childNode(withName: "htGGJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHairCapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGJDew(on root: SCNNode) {
        if root.childNode(withName: "htGGJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHairCapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHairCapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHairCapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGJStone(on root: SCNNode) {
        if root.childNode(withName: "htGGJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHairCapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHairCapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHairCapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGJBase(on root: SCNNode) {
        if root.childNode(withName: "htGGJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHairCapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHairCapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHairCapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
