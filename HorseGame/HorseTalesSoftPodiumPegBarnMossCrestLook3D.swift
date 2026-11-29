import SceneKit
import UIKit

/// Soft HT SoftPodiumPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZGBlooms(on: root)
        addIZGStems(on: root)
        addIZGLeaves(on: root)
        addIZGBees(on: root)
        addIZGDew(on: root)
        addIZGGrass(on: root)
        addIZGButterfly(on: root)
        addIZGStone(on: root)
        addIZGSoil(on: root)
        addIZGCloth(on: root)
        addIZGBase(on: root)
        addIZGShadow(on: root)
        polishSoftPodiumPegBarnMossCrestMaterials(on: root)
    }

    private static func addIZGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZGStems(on root: SCNNode) {
        if root.childNode(withName: "htIZGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZGBees(on root: SCNNode) {
        if root.childNode(withName: "htIZGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZGDew(on root: SCNNode) {
        if root.childNode(withName: "htIZGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZGStone(on root: SCNNode) {
        if root.childNode(withName: "htIZGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZGBase(on root: SCNNode) {
        if root.childNode(withName: "htIZGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
