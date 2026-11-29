import SceneKit
import UIKit

/// Soft HT SoftPodiumSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYRBlooms(on: root)
        addIYRStems(on: root)
        addIYRLeaves(on: root)
        addIYRBees(on: root)
        addIYRDew(on: root)
        addIYRGrass(on: root)
        addIYRButterfly(on: root)
        addIYRStone(on: root)
        addIYRSoil(on: root)
        addIYRCloth(on: root)
        addIYRBase(on: root)
        addIYRShadow(on: root)
        polishSoftPodiumSilverBarnMossCrestMaterials(on: root)
    }

    private static func addIYRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYRStems(on root: SCNNode) {
        if root.childNode(withName: "htIYRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYRBees(on root: SCNNode) {
        if root.childNode(withName: "htIYRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYRDew(on root: SCNNode) {
        if root.childNode(withName: "htIYRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYRStone(on root: SCNNode) {
        if root.childNode(withName: "htIYRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYRBase(on root: SCNNode) {
        if root.childNode(withName: "htIYRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
