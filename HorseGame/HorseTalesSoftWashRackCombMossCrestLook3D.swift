import SceneKit
import UIKit

/// Soft HT SoftWashRackCombMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackCombMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFYBlooms(on: root)
        addHFYStems(on: root)
        addHFYLeaves(on: root)
        addHFYBees(on: root)
        addHFYDew(on: root)
        addHFYGrass(on: root)
        addHFYButterfly(on: root)
        addHFYStone(on: root)
        addHFYSoil(on: root)
        addHFYCloth(on: root)
        addHFYBase(on: root)
        addHFYShadow(on: root)
        polishSoftWashRackCombMossCrestMaterials(on: root)
    }

    private static func addHFYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackCombMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFYStems(on root: SCNNode) {
        if root.childNode(withName: "htHFYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackCombMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackCombMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFYBees(on root: SCNNode) {
        if root.childNode(withName: "htHFYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackCombMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFYDew(on root: SCNNode) {
        if root.childNode(withName: "htHFYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackCombMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackCombMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackCombMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFYStone(on root: SCNNode) {
        if root.childNode(withName: "htHFYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackCombMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashRackCombMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashRackCombMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFYBase(on root: SCNNode) {
        if root.childNode(withName: "htHFYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashRackCombMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashRackCombMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackCombMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
