import SceneKit
import UIKit

/// Soft HT SoftWashRackShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFTBlooms(on: root)
        addHFTStems(on: root)
        addHFTLeaves(on: root)
        addHFTBees(on: root)
        addHFTDew(on: root)
        addHFTGrass(on: root)
        addHFTButterfly(on: root)
        addHFTStone(on: root)
        addHFTSoil(on: root)
        addHFTCloth(on: root)
        addHFTBase(on: root)
        addHFTShadow(on: root)
        polishSoftWashRackShelfMossCrestMaterials(on: root)
    }

    private static func addHFTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFTStems(on root: SCNNode) {
        if root.childNode(withName: "htHFTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFTBees(on root: SCNNode) {
        if root.childNode(withName: "htHFTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFTDew(on root: SCNNode) {
        if root.childNode(withName: "htHFTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFTStone(on root: SCNNode) {
        if root.childNode(withName: "htHFTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFTBase(on root: SCNNode) {
        if root.childNode(withName: "htHFTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
