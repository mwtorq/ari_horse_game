import SceneKit
import UIKit

/// Soft HT SoftHeelDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeelDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUJBlooms(on: root)
        addEUJStems(on: root)
        addEUJLeaves(on: root)
        addEUJBees(on: root)
        addEUJDew(on: root)
        addEUJGrass(on: root)
        addEUJButterfly(on: root)
        addEUJStone(on: root)
        addEUJSoil(on: root)
        addEUJCloth(on: root)
        addEUJBase(on: root)
        addEUJShadow(on: root)
        polishSoftHeelDollyMossCrestMaterials(on: root)
    }

    private static func addEUJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeelDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUJStems(on root: SCNNode) {
        if root.childNode(withName: "htEUJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeelDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeelDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUJBees(on root: SCNNode) {
        if root.childNode(withName: "htEUJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeelDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUJDew(on root: SCNNode) {
        if root.childNode(withName: "htEUJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeelDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeelDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeelDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUJStone(on root: SCNNode) {
        if root.childNode(withName: "htEUJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeelDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeelDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeelDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUJBase(on root: SCNNode) {
        if root.childNode(withName: "htEUJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeelDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeelDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeelDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
