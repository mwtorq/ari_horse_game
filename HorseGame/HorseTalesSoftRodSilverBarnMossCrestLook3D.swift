import SceneKit
import UIKit

/// Soft HT SoftRodSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIJBlooms(on: root)
        addKIJStems(on: root)
        addKIJLeaves(on: root)
        addKIJBees(on: root)
        addKIJDew(on: root)
        addKIJGrass(on: root)
        addKIJButterfly(on: root)
        addKIJStone(on: root)
        addKIJSoil(on: root)
        addKIJCloth(on: root)
        addKIJBase(on: root)
        addKIJShadow(on: root)
        polishSoftRodSilverBarnMossCrestMaterials(on: root)
    }

    private static func addKIJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIJStems(on root: SCNNode) {
        if root.childNode(withName: "htKIJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIJBees(on root: SCNNode) {
        if root.childNode(withName: "htKIJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIJDew(on root: SCNNode) {
        if root.childNode(withName: "htKIJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIJStone(on root: SCNNode) {
        if root.childNode(withName: "htKIJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIJBase(on root: SCNNode) {
        if root.childNode(withName: "htKIJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
