import SceneKit
import UIKit

/// Soft HT SoftLaneGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaneGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATJBlooms(on: root)
        addATJStems(on: root)
        addATJLeaves(on: root)
        addATJBees(on: root)
        addATJDew(on: root)
        addATJGrass(on: root)
        addATJButterfly(on: root)
        addATJStone(on: root)
        addATJSoil(on: root)
        addATJCloth(on: root)
        addATJBase(on: root)
        addATJShadow(on: root)
        polishSoftLaneGateMossCrestMaterials(on: root)
    }

    private static func addATJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaneGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATJStems(on root: SCNNode) {
        if root.childNode(withName: "htATJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaneGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaneGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATJBees(on root: SCNNode) {
        if root.childNode(withName: "htATJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaneGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATJDew(on root: SCNNode) {
        if root.childNode(withName: "htATJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaneGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATJGrass(on root: SCNNode) {
        if root.childNode(withName: "htATJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaneGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaneGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATJStone(on root: SCNNode) {
        if root.childNode(withName: "htATJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaneGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATJSoil(on root: SCNNode) {
        if root.childNode(withName: "htATJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaneGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATJCloth(on root: SCNNode) {
        if root.childNode(withName: "htATJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaneGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATJBase(on root: SCNNode) {
        if root.childNode(withName: "htATJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaneGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATJShadow(on root: SCNNode) {
        if root.childNode(withName: "htATJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaneGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaneGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
