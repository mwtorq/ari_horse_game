import SceneKit
import UIKit

/// Soft HT SoftBobbinEndBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinEndBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEJBlooms(on: root)
        addKEJStems(on: root)
        addKEJLeaves(on: root)
        addKEJBees(on: root)
        addKEJDew(on: root)
        addKEJGrass(on: root)
        addKEJButterfly(on: root)
        addKEJStone(on: root)
        addKEJSoil(on: root)
        addKEJCloth(on: root)
        addKEJBase(on: root)
        addKEJShadow(on: root)
        polishSoftBobbinEndBarnMossCrestMaterials(on: root)
    }

    private static func addKEJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinEndBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEJStems(on root: SCNNode) {
        if root.childNode(withName: "htKEJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinEndBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinEndBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEJBees(on root: SCNNode) {
        if root.childNode(withName: "htKEJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinEndBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEJDew(on root: SCNNode) {
        if root.childNode(withName: "htKEJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinEndBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinEndBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinEndBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEJStone(on root: SCNNode) {
        if root.childNode(withName: "htKEJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinEndBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinEndBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinEndBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEJBase(on root: SCNNode) {
        if root.childNode(withName: "htKEJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinEndBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinEndBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinEndBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
