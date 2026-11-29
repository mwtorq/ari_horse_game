import SceneKit
import UIKit

/// Soft HT SoftGalenaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGalenaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWiaBlooms(on: root)
        addWiaStems(on: root)
        addWiaLeaves(on: root)
        addWiaBees(on: root)
        addWiaDew(on: root)
        addWiaGrass(on: root)
        addWiaButterfly(on: root)
        addWiaStone(on: root)
        addWiaSoil(on: root)
        addWiaCloth(on: root)
        addWiaBase(on: root)
        addWiaShadow(on: root)
        polishSoftGalenaMossCrestMaterials(on: root)
    }

    private static func addWiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGalenaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWiaStems(on root: SCNNode) {
        if root.childNode(withName: "htWiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGalenaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGalenaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWiaBees(on root: SCNNode) {
        if root.childNode(withName: "htWiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGalenaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWiaDew(on root: SCNNode) {
        if root.childNode(withName: "htWiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGalenaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htWiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGalenaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGalenaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWiaStone(on root: SCNNode) {
        if root.childNode(withName: "htWiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGalenaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htWiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGalenaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htWiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGalenaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWiaBase(on root: SCNNode) {
        if root.childNode(withName: "htWiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGalenaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htWiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGalenaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGalenaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
