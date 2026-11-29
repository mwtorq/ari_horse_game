import SceneKit
import UIKit

/// Soft HT SoftSpeakerPoleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpeakerPoleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGITBlooms(on: root)
        addGITStems(on: root)
        addGITLeaves(on: root)
        addGITBees(on: root)
        addGITDew(on: root)
        addGITGrass(on: root)
        addGITButterfly(on: root)
        addGITStone(on: root)
        addGITSoil(on: root)
        addGITCloth(on: root)
        addGITBase(on: root)
        addGITShadow(on: root)
        polishSoftSpeakerPoleBarnMossCrestMaterials(on: root)
    }

    private static func addGITBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGITBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpeakerPoleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGITStems(on root: SCNNode) {
        if root.childNode(withName: "htGITStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpeakerPoleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGITLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGITLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpeakerPoleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGITBees(on root: SCNNode) {
        if root.childNode(withName: "htGITBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpeakerPoleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGITDew(on root: SCNNode) {
        if root.childNode(withName: "htGITDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpeakerPoleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGITGrass(on root: SCNNode) {
        if root.childNode(withName: "htGITGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpeakerPoleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGITButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGITButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpeakerPoleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGITStone(on root: SCNNode) {
        if root.childNode(withName: "htGITStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpeakerPoleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGITSoil(on root: SCNNode) {
        if root.childNode(withName: "htGITSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpeakerPoleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGITCloth(on root: SCNNode) {
        if root.childNode(withName: "htGITCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpeakerPoleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGITBase(on root: SCNNode) {
        if root.childNode(withName: "htGITBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpeakerPoleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGITShadow(on root: SCNNode) {
        if root.childNode(withName: "htGITShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGITShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpeakerPoleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpeakerPoleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
