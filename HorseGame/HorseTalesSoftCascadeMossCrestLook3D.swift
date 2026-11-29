import SceneKit
import UIKit

/// Soft HT SoftCascadeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCascadeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMioBlooms(on: root)
        addMioStems(on: root)
        addMioLeaves(on: root)
        addMioBees(on: root)
        addMioDew(on: root)
        addMioGrass(on: root)
        addMioButterfly(on: root)
        addMioStone(on: root)
        addMioSoil(on: root)
        addMioCloth(on: root)
        addMioBase(on: root)
        addMioShadow(on: root)
        polishSoftCascadeMossCrestMaterials(on: root)
    }

    private static func addMioBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMioBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCascadeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMioStems(on root: SCNNode) {
        if root.childNode(withName: "htMioStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCascadeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMioLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMioLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCascadeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMioBees(on root: SCNNode) {
        if root.childNode(withName: "htMioBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCascadeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMioDew(on root: SCNNode) {
        if root.childNode(withName: "htMioDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCascadeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMioGrass(on root: SCNNode) {
        if root.childNode(withName: "htMioGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCascadeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMioButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMioButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCascadeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMioStone(on root: SCNNode) {
        if root.childNode(withName: "htMioStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCascadeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMioSoil(on root: SCNNode) {
        if root.childNode(withName: "htMioSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCascadeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMioCloth(on root: SCNNode) {
        if root.childNode(withName: "htMioCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCascadeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMioBase(on root: SCNNode) {
        if root.childNode(withName: "htMioBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCascadeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMioShadow(on root: SCNNode) {
        if root.childNode(withName: "htMioShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMioShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCascadeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCascadeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
