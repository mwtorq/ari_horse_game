import SceneKit
import UIKit

/// Soft HT SoftPastureDrainBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureDrainBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZTBlooms(on: root)
        addGZTStems(on: root)
        addGZTLeaves(on: root)
        addGZTBees(on: root)
        addGZTDew(on: root)
        addGZTGrass(on: root)
        addGZTButterfly(on: root)
        addGZTStone(on: root)
        addGZTSoil(on: root)
        addGZTCloth(on: root)
        addGZTBase(on: root)
        addGZTShadow(on: root)
        polishSoftPastureDrainBarnMossCrestMaterials(on: root)
    }

    private static func addGZTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureDrainBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZTStems(on root: SCNNode) {
        if root.childNode(withName: "htGZTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureDrainBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureDrainBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZTBees(on root: SCNNode) {
        if root.childNode(withName: "htGZTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureDrainBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZTDew(on root: SCNNode) {
        if root.childNode(withName: "htGZTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureDrainBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureDrainBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureDrainBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZTStone(on root: SCNNode) {
        if root.childNode(withName: "htGZTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureDrainBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureDrainBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureDrainBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZTBase(on root: SCNNode) {
        if root.childNode(withName: "htGZTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureDrainBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureDrainBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureDrainBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
