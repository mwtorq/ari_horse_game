import SceneKit
import UIKit

/// Soft HT SoftWaterTankBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterTankBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWTBlooms(on: root)
        addGWTStems(on: root)
        addGWTLeaves(on: root)
        addGWTBees(on: root)
        addGWTDew(on: root)
        addGWTGrass(on: root)
        addGWTButterfly(on: root)
        addGWTStone(on: root)
        addGWTSoil(on: root)
        addGWTCloth(on: root)
        addGWTBase(on: root)
        addGWTShadow(on: root)
        polishSoftWaterTankBarnMossCrestMaterials(on: root)
    }

    private static func addGWTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterTankBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWTStems(on root: SCNNode) {
        if root.childNode(withName: "htGWTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterTankBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterTankBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWTBees(on root: SCNNode) {
        if root.childNode(withName: "htGWTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterTankBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWTDew(on root: SCNNode) {
        if root.childNode(withName: "htGWTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterTankBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterTankBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterTankBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWTStone(on root: SCNNode) {
        if root.childNode(withName: "htGWTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterTankBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterTankBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterTankBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWTBase(on root: SCNNode) {
        if root.childNode(withName: "htGWTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterTankBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterTankBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterTankBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
