import SceneKit
import UIKit

/// Soft HT SoftPortablePenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPortablePenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVJBlooms(on: root)
        addFVJStems(on: root)
        addFVJLeaves(on: root)
        addFVJBees(on: root)
        addFVJDew(on: root)
        addFVJGrass(on: root)
        addFVJButterfly(on: root)
        addFVJStone(on: root)
        addFVJSoil(on: root)
        addFVJCloth(on: root)
        addFVJBase(on: root)
        addFVJShadow(on: root)
        polishSoftPortablePenBarnMossCrestMaterials(on: root)
    }

    private static func addFVJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPortablePenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVJStems(on root: SCNNode) {
        if root.childNode(withName: "htFVJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPortablePenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPortablePenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVJBees(on root: SCNNode) {
        if root.childNode(withName: "htFVJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPortablePenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVJDew(on root: SCNNode) {
        if root.childNode(withName: "htFVJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPortablePenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPortablePenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPortablePenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVJStone(on root: SCNNode) {
        if root.childNode(withName: "htFVJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPortablePenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPortablePenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPortablePenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVJBase(on root: SCNNode) {
        if root.childNode(withName: "htFVJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPortablePenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPortablePenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPortablePenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
