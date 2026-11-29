import SceneKit
import UIKit

/// Soft HT SoftBarnCameraBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnCameraBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPTBlooms(on: root)
        addGPTStems(on: root)
        addGPTLeaves(on: root)
        addGPTBees(on: root)
        addGPTDew(on: root)
        addGPTGrass(on: root)
        addGPTButterfly(on: root)
        addGPTStone(on: root)
        addGPTSoil(on: root)
        addGPTCloth(on: root)
        addGPTBase(on: root)
        addGPTShadow(on: root)
        polishSoftBarnCameraBarnMossCrestMaterials(on: root)
    }

    private static func addGPTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnCameraBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPTStems(on root: SCNNode) {
        if root.childNode(withName: "htGPTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnCameraBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnCameraBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPTBees(on root: SCNNode) {
        if root.childNode(withName: "htGPTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnCameraBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPTDew(on root: SCNNode) {
        if root.childNode(withName: "htGPTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnCameraBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnCameraBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnCameraBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPTStone(on root: SCNNode) {
        if root.childNode(withName: "htGPTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnCameraBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnCameraBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnCameraBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPTBase(on root: SCNNode) {
        if root.childNode(withName: "htGPTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnCameraBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnCameraBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnCameraBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
