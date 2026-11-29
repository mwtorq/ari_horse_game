import SceneKit
import UIKit

/// Soft HT SoftWaterSealBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterSealBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXIBlooms(on: root)
        addGXIStems(on: root)
        addGXILeaves(on: root)
        addGXIBees(on: root)
        addGXIDew(on: root)
        addGXIGrass(on: root)
        addGXIButterfly(on: root)
        addGXIStone(on: root)
        addGXISoil(on: root)
        addGXICloth(on: root)
        addGXIBase(on: root)
        addGXIShadow(on: root)
        polishSoftWaterSealBarnMossCrestMaterials(on: root)
    }

    private static func addGXIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterSealBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXIStems(on root: SCNNode) {
        if root.childNode(withName: "htGXIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterSealBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterSealBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXIBees(on root: SCNNode) {
        if root.childNode(withName: "htGXIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterSealBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXIDew(on root: SCNNode) {
        if root.childNode(withName: "htGXIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterSealBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterSealBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterSealBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXIStone(on root: SCNNode) {
        if root.childNode(withName: "htGXIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterSealBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXISoil(on root: SCNNode) {
        if root.childNode(withName: "htGXISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterSealBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXICloth(on root: SCNNode) {
        if root.childNode(withName: "htGXICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterSealBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXIBase(on root: SCNNode) {
        if root.childNode(withName: "htGXIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterSealBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterSealBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterSealBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
