import SceneKit
import UIKit

/// Soft HT SoftPodiumPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZTBlooms(on: root)
        addIZTStems(on: root)
        addIZTLeaves(on: root)
        addIZTBees(on: root)
        addIZTDew(on: root)
        addIZTGrass(on: root)
        addIZTButterfly(on: root)
        addIZTStone(on: root)
        addIZTSoil(on: root)
        addIZTCloth(on: root)
        addIZTBase(on: root)
        addIZTShadow(on: root)
        polishSoftPodiumPinBarnMossCrestMaterials(on: root)
    }

    private static func addIZTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZTStems(on root: SCNNode) {
        if root.childNode(withName: "htIZTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZTBees(on root: SCNNode) {
        if root.childNode(withName: "htIZTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZTDew(on root: SCNNode) {
        if root.childNode(withName: "htIZTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZTStone(on root: SCNNode) {
        if root.childNode(withName: "htIZTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZTBase(on root: SCNNode) {
        if root.childNode(withName: "htIZTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
