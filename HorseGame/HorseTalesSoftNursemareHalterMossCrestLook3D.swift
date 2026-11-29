import SceneKit
import UIKit

/// Soft HT SoftNursemareHalterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNursemareHalterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCTBlooms(on: root)
        addGCTStems(on: root)
        addGCTLeaves(on: root)
        addGCTBees(on: root)
        addGCTDew(on: root)
        addGCTGrass(on: root)
        addGCTButterfly(on: root)
        addGCTStone(on: root)
        addGCTSoil(on: root)
        addGCTCloth(on: root)
        addGCTBase(on: root)
        addGCTShadow(on: root)
        polishSoftNursemareHalterMossCrestMaterials(on: root)
    }

    private static func addGCTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNursemareHalterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCTStems(on root: SCNNode) {
        if root.childNode(withName: "htGCTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNursemareHalterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNursemareHalterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCTBees(on root: SCNNode) {
        if root.childNode(withName: "htGCTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNursemareHalterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCTDew(on root: SCNNode) {
        if root.childNode(withName: "htGCTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNursemareHalterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNursemareHalterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNursemareHalterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCTStone(on root: SCNNode) {
        if root.childNode(withName: "htGCTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNursemareHalterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNursemareHalterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNursemareHalterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCTBase(on root: SCNNode) {
        if root.childNode(withName: "htGCTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNursemareHalterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNursemareHalterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNursemareHalterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
