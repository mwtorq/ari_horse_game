import SceneKit
import UIKit

/// Soft HT SoftPodiumStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZVBlooms(on: root)
        addIZVStems(on: root)
        addIZVLeaves(on: root)
        addIZVBees(on: root)
        addIZVDew(on: root)
        addIZVGrass(on: root)
        addIZVButterfly(on: root)
        addIZVStone(on: root)
        addIZVSoil(on: root)
        addIZVCloth(on: root)
        addIZVBase(on: root)
        addIZVShadow(on: root)
        polishSoftPodiumStandBarnMossCrestMaterials(on: root)
    }

    private static func addIZVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZVStems(on root: SCNNode) {
        if root.childNode(withName: "htIZVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZVBees(on root: SCNNode) {
        if root.childNode(withName: "htIZVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZVDew(on root: SCNNode) {
        if root.childNode(withName: "htIZVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZVStone(on root: SCNNode) {
        if root.childNode(withName: "htIZVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZVBase(on root: SCNNode) {
        if root.childNode(withName: "htIZVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
