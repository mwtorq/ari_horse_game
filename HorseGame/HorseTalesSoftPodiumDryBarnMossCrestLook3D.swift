import SceneKit
import UIKit

/// Soft HT SoftPodiumDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZLBlooms(on: root)
        addIZLStems(on: root)
        addIZLLeaves(on: root)
        addIZLBees(on: root)
        addIZLDew(on: root)
        addIZLGrass(on: root)
        addIZLButterfly(on: root)
        addIZLStone(on: root)
        addIZLSoil(on: root)
        addIZLCloth(on: root)
        addIZLBase(on: root)
        addIZLShadow(on: root)
        polishSoftPodiumDryBarnMossCrestMaterials(on: root)
    }

    private static func addIZLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZLStems(on root: SCNNode) {
        if root.childNode(withName: "htIZLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZLBees(on root: SCNNode) {
        if root.childNode(withName: "htIZLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZLDew(on root: SCNNode) {
        if root.childNode(withName: "htIZLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZLStone(on root: SCNNode) {
        if root.childNode(withName: "htIZLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZLBase(on root: SCNNode) {
        if root.childNode(withName: "htIZLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
