import SceneKit
import UIKit

/// Soft HT SoftBobbinClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDTBlooms(on: root)
        addKDTStems(on: root)
        addKDTLeaves(on: root)
        addKDTBees(on: root)
        addKDTDew(on: root)
        addKDTGrass(on: root)
        addKDTButterfly(on: root)
        addKDTStone(on: root)
        addKDTSoil(on: root)
        addKDTCloth(on: root)
        addKDTBase(on: root)
        addKDTShadow(on: root)
        polishSoftBobbinClothMossCrestMaterials(on: root)
    }

    private static func addKDTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDTStems(on root: SCNNode) {
        if root.childNode(withName: "htKDTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDTBees(on root: SCNNode) {
        if root.childNode(withName: "htKDTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDTDew(on root: SCNNode) {
        if root.childNode(withName: "htKDTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDTGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDTStone(on root: SCNNode) {
        if root.childNode(withName: "htKDTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDTSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDTCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDTBase(on root: SCNNode) {
        if root.childNode(withName: "htKDTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDTShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
