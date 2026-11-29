import SceneKit
import UIKit

/// Soft HT SoftBandHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMTBlooms(on: root)
        addKMTStems(on: root)
        addKMTLeaves(on: root)
        addKMTBees(on: root)
        addKMTDew(on: root)
        addKMTGrass(on: root)
        addKMTButterfly(on: root)
        addKMTStone(on: root)
        addKMTSoil(on: root)
        addKMTCloth(on: root)
        addKMTBase(on: root)
        addKMTShadow(on: root)
        polishSoftBandHangerMossCrestMaterials(on: root)
    }

    private static func addKMTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMTStems(on root: SCNNode) {
        if root.childNode(withName: "htKMTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMTBees(on root: SCNNode) {
        if root.childNode(withName: "htKMTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMTDew(on root: SCNNode) {
        if root.childNode(withName: "htKMTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMTGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMTStone(on root: SCNNode) {
        if root.childNode(withName: "htKMTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMTSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMTCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMTBase(on root: SCNNode) {
        if root.childNode(withName: "htKMTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMTShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBandHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
