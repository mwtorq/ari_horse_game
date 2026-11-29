import SceneKit
import UIKit

/// Soft HT SoftWarmingPlateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWarmingPlateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCABlooms(on: root)
        addGCAStems(on: root)
        addGCALeaves(on: root)
        addGCABees(on: root)
        addGCADew(on: root)
        addGCAGrass(on: root)
        addGCAButterfly(on: root)
        addGCAStone(on: root)
        addGCASoil(on: root)
        addGCACloth(on: root)
        addGCABase(on: root)
        addGCAShadow(on: root)
        polishSoftWarmingPlateBarnMossCrestMaterials(on: root)
    }

    private static func addGCABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWarmingPlateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCAStems(on root: SCNNode) {
        if root.childNode(withName: "htGCAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWarmingPlateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWarmingPlateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCABees(on root: SCNNode) {
        if root.childNode(withName: "htGCABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWarmingPlateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCADew(on root: SCNNode) {
        if root.childNode(withName: "htGCADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWarmingPlateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWarmingPlateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWarmingPlateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCAStone(on root: SCNNode) {
        if root.childNode(withName: "htGCAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWarmingPlateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCASoil(on root: SCNNode) {
        if root.childNode(withName: "htGCASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWarmingPlateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCACloth(on root: SCNNode) {
        if root.childNode(withName: "htGCACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWarmingPlateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCABase(on root: SCNNode) {
        if root.childNode(withName: "htGCABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWarmingPlateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWarmingPlateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWarmingPlateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
