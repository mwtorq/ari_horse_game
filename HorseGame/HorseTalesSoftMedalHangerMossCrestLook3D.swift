import SceneKit
import UIKit

/// Soft HT SoftMedalHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQTBlooms(on: root)
        addIQTStems(on: root)
        addIQTLeaves(on: root)
        addIQTBees(on: root)
        addIQTDew(on: root)
        addIQTGrass(on: root)
        addIQTButterfly(on: root)
        addIQTStone(on: root)
        addIQTSoil(on: root)
        addIQTCloth(on: root)
        addIQTBase(on: root)
        addIQTShadow(on: root)
        polishSoftMedalHangerMossCrestMaterials(on: root)
    }

    private static func addIQTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQTStems(on root: SCNNode) {
        if root.childNode(withName: "htIQTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQTBees(on root: SCNNode) {
        if root.childNode(withName: "htIQTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQTDew(on root: SCNNode) {
        if root.childNode(withName: "htIQTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQTStone(on root: SCNNode) {
        if root.childNode(withName: "htIQTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQTBase(on root: SCNNode) {
        if root.childNode(withName: "htIQTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
