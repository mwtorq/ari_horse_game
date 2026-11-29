import SceneKit
import UIKit

/// Soft HT SoftCupEngraveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupEngraveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDJBlooms(on: root)
        addJDJStems(on: root)
        addJDJLeaves(on: root)
        addJDJBees(on: root)
        addJDJDew(on: root)
        addJDJGrass(on: root)
        addJDJButterfly(on: root)
        addJDJStone(on: root)
        addJDJSoil(on: root)
        addJDJCloth(on: root)
        addJDJBase(on: root)
        addJDJShadow(on: root)
        polishSoftCupEngraveMossCrestMaterials(on: root)
    }

    private static func addJDJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupEngraveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDJStems(on root: SCNNode) {
        if root.childNode(withName: "htJDJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupEngraveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupEngraveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDJBees(on root: SCNNode) {
        if root.childNode(withName: "htJDJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupEngraveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDJDew(on root: SCNNode) {
        if root.childNode(withName: "htJDJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupEngraveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupEngraveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupEngraveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDJStone(on root: SCNNode) {
        if root.childNode(withName: "htJDJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupEngraveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupEngraveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupEngraveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDJBase(on root: SCNNode) {
        if root.childNode(withName: "htJDJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupEngraveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupEngraveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupEngraveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
