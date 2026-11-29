import SceneKit
import UIKit

/// Soft HT SoftShowRacerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShowRacerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPJBlooms(on: root)
        addBPJStems(on: root)
        addBPJLeaves(on: root)
        addBPJBees(on: root)
        addBPJDew(on: root)
        addBPJGrass(on: root)
        addBPJButterfly(on: root)
        addBPJStone(on: root)
        addBPJSoil(on: root)
        addBPJCloth(on: root)
        addBPJBase(on: root)
        addBPJShadow(on: root)
        polishSoftShowRacerMossCrestMaterials(on: root)
    }

    private static func addBPJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShowRacerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPJStems(on root: SCNNode) {
        if root.childNode(withName: "htBPJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShowRacerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShowRacerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPJBees(on root: SCNNode) {
        if root.childNode(withName: "htBPJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShowRacerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPJDew(on root: SCNNode) {
        if root.childNode(withName: "htBPJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShowRacerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShowRacerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShowRacerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPJStone(on root: SCNNode) {
        if root.childNode(withName: "htBPJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShowRacerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShowRacerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShowRacerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPJBase(on root: SCNNode) {
        if root.childNode(withName: "htBPJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShowRacerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShowRacerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShowRacerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
