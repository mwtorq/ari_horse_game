import SceneKit
import UIKit

/// Soft HT SoftCrupperBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrupperBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJJBlooms(on: root)
        addFJJStems(on: root)
        addFJJLeaves(on: root)
        addFJJBees(on: root)
        addFJJDew(on: root)
        addFJJGrass(on: root)
        addFJJButterfly(on: root)
        addFJJStone(on: root)
        addFJJSoil(on: root)
        addFJJCloth(on: root)
        addFJJBase(on: root)
        addFJJShadow(on: root)
        polishSoftCrupperBarnMossCrestMaterials(on: root)
    }

    private static func addFJJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrupperBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJJStems(on root: SCNNode) {
        if root.childNode(withName: "htFJJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrupperBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrupperBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJJBees(on root: SCNNode) {
        if root.childNode(withName: "htFJJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrupperBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJJDew(on root: SCNNode) {
        if root.childNode(withName: "htFJJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrupperBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrupperBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrupperBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJJStone(on root: SCNNode) {
        if root.childNode(withName: "htFJJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrupperBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrupperBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrupperBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJJBase(on root: SCNNode) {
        if root.childNode(withName: "htFJJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrupperBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrupperBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrupperBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
