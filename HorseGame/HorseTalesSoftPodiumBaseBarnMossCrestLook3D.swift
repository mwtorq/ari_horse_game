import SceneKit
import UIKit

/// Soft HT SoftPodiumBaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumBaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZPBlooms(on: root)
        addIZPStems(on: root)
        addIZPLeaves(on: root)
        addIZPBees(on: root)
        addIZPDew(on: root)
        addIZPGrass(on: root)
        addIZPButterfly(on: root)
        addIZPStone(on: root)
        addIZPSoil(on: root)
        addIZPCloth(on: root)
        addIZPBase(on: root)
        addIZPShadow(on: root)
        polishSoftPodiumBaseBarnMossCrestMaterials(on: root)
    }

    private static func addIZPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumBaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZPStems(on root: SCNNode) {
        if root.childNode(withName: "htIZPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumBaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumBaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZPBees(on root: SCNNode) {
        if root.childNode(withName: "htIZPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumBaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZPDew(on root: SCNNode) {
        if root.childNode(withName: "htIZPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumBaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumBaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumBaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZPStone(on root: SCNNode) {
        if root.childNode(withName: "htIZPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumBaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumBaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumBaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZPBase(on root: SCNNode) {
        if root.childNode(withName: "htIZPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumBaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumBaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumBaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
