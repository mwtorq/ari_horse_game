import SceneKit
import UIKit

/// Soft HT SoftDiplomaTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOJBlooms(on: root)
        addJOJStems(on: root)
        addJOJLeaves(on: root)
        addJOJBees(on: root)
        addJOJDew(on: root)
        addJOJGrass(on: root)
        addJOJButterfly(on: root)
        addJOJStone(on: root)
        addJOJSoil(on: root)
        addJOJCloth(on: root)
        addJOJBase(on: root)
        addJOJShadow(on: root)
        polishSoftDiplomaTubeMossCrestMaterials(on: root)
    }

    private static func addJOJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOJStems(on root: SCNNode) {
        if root.childNode(withName: "htJOJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOJBees(on root: SCNNode) {
        if root.childNode(withName: "htJOJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOJDew(on root: SCNNode) {
        if root.childNode(withName: "htJOJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOJStone(on root: SCNNode) {
        if root.childNode(withName: "htJOJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOJBase(on root: SCNNode) {
        if root.childNode(withName: "htJOJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDiplomaTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
