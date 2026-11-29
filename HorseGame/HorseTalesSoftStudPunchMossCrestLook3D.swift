import SceneKit
import UIKit

/// Soft HT SoftStudPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStudPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFJBlooms(on: root)
        addCFJStems(on: root)
        addCFJLeaves(on: root)
        addCFJBees(on: root)
        addCFJDew(on: root)
        addCFJGrass(on: root)
        addCFJButterfly(on: root)
        addCFJStone(on: root)
        addCFJSoil(on: root)
        addCFJCloth(on: root)
        addCFJBase(on: root)
        addCFJShadow(on: root)
        polishSoftStudPunchMossCrestMaterials(on: root)
    }

    private static func addCFJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStudPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFJStems(on root: SCNNode) {
        if root.childNode(withName: "htCFJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStudPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStudPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFJBees(on root: SCNNode) {
        if root.childNode(withName: "htCFJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStudPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFJDew(on root: SCNNode) {
        if root.childNode(withName: "htCFJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStudPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStudPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStudPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFJStone(on root: SCNNode) {
        if root.childNode(withName: "htCFJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStudPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStudPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStudPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFJBase(on root: SCNNode) {
        if root.childNode(withName: "htCFJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStudPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStudPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStudPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
