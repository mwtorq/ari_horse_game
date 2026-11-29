import SceneKit
import UIKit

/// Soft HT SoftPodiumGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYVBlooms(on: root)
        addIYVStems(on: root)
        addIYVLeaves(on: root)
        addIYVBees(on: root)
        addIYVDew(on: root)
        addIYVGrass(on: root)
        addIYVButterfly(on: root)
        addIYVStone(on: root)
        addIYVSoil(on: root)
        addIYVCloth(on: root)
        addIYVBase(on: root)
        addIYVShadow(on: root)
        polishSoftPodiumGreenBarnMossCrestMaterials(on: root)
    }

    private static func addIYVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYVStems(on root: SCNNode) {
        if root.childNode(withName: "htIYVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYVBees(on root: SCNNode) {
        if root.childNode(withName: "htIYVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYVDew(on root: SCNNode) {
        if root.childNode(withName: "htIYVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYVStone(on root: SCNNode) {
        if root.childNode(withName: "htIYVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYVBase(on root: SCNNode) {
        if root.childNode(withName: "htIYVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
