import SceneKit
import UIKit

/// Soft HT SoftWashRackRinseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackRinseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGDBlooms(on: root)
        addHGDStems(on: root)
        addHGDLeaves(on: root)
        addHGDBees(on: root)
        addHGDDew(on: root)
        addHGDGrass(on: root)
        addHGDButterfly(on: root)
        addHGDStone(on: root)
        addHGDSoil(on: root)
        addHGDCloth(on: root)
        addHGDBase(on: root)
        addHGDShadow(on: root)
        polishSoftWashRackRinseMossCrestMaterials(on: root)
    }

    private static func addHGDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackRinseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGDStems(on root: SCNNode) {
        if root.childNode(withName: "htHGDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackRinseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackRinseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGDBees(on root: SCNNode) {
        if root.childNode(withName: "htHGDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackRinseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGDDew(on root: SCNNode) {
        if root.childNode(withName: "htHGDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackRinseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackRinseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackRinseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGDStone(on root: SCNNode) {
        if root.childNode(withName: "htHGDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackRinseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackRinseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackRinseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGDBase(on root: SCNNode) {
        if root.childNode(withName: "htHGDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackRinseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackRinseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackRinseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
