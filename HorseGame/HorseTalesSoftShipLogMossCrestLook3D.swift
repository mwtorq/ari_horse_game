import SceneKit
import UIKit

/// Soft HT SoftShipLogMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShipLogMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJtqBlooms(on: root)
        addJtqStems(on: root)
        addJtqLeaves(on: root)
        addJtqBees(on: root)
        addJtqDew(on: root)
        addJtqGrass(on: root)
        addJtqButterfly(on: root)
        addJtqStone(on: root)
        addJtqSoil(on: root)
        addJtqCloth(on: root)
        addJtqBase(on: root)
        addJtqShadow(on: root)
        polishSoftShipLogMossCrestMaterials(on: root)
    }

    private static func addJtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShipLogMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtqStems(on root: SCNNode) {
        if root.childNode(withName: "htJtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShipLogMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShipLogMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJtqBees(on root: SCNNode) {
        if root.childNode(withName: "htJtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShipLogMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtqDew(on root: SCNNode) {
        if root.childNode(withName: "htJtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShipLogMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htJtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShipLogMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShipLogMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtqStone(on root: SCNNode) {
        if root.childNode(withName: "htJtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShipLogMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htJtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShipLogMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htJtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShipLogMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtqBase(on root: SCNNode) {
        if root.childNode(withName: "htJtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShipLogMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htJtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShipLogMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShipLogMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
