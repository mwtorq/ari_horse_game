import SceneKit
import UIKit

/// Soft HT SoftMilkweedPodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilkweedPodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUckBlooms(on: root)
        addUckStems(on: root)
        addUckLeaves(on: root)
        addUckBees(on: root)
        addUckDew(on: root)
        addUckGrass(on: root)
        addUckButterfly(on: root)
        addUckStone(on: root)
        addUckSoil(on: root)
        addUckCloth(on: root)
        addUckBase(on: root)
        addUckShadow(on: root)
        polishSoftMilkweedPodMossCrestMaterials(on: root)
    }

    private static func addUckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilkweedPodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUckStems(on root: SCNNode) {
        if root.childNode(withName: "htUckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilkweedPodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilkweedPodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUckBees(on root: SCNNode) {
        if root.childNode(withName: "htUckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilkweedPodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUckDew(on root: SCNNode) {
        if root.childNode(withName: "htUckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilkweedPodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUckGrass(on root: SCNNode) {
        if root.childNode(withName: "htUckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilkweedPodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilkweedPodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUckStone(on root: SCNNode) {
        if root.childNode(withName: "htUckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilkweedPodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUckSoil(on root: SCNNode) {
        if root.childNode(withName: "htUckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilkweedPodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUckCloth(on root: SCNNode) {
        if root.childNode(withName: "htUckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilkweedPodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUckBase(on root: SCNNode) {
        if root.childNode(withName: "htUckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilkweedPodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUckShadow(on root: SCNNode) {
        if root.childNode(withName: "htUckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUckShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilkweedPodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilkweedPodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
