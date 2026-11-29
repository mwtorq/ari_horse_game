import SceneKit
import UIKit

/// Soft HT SoftObservationDeckMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftObservationDeckMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSWBlooms(on: root)
        addDSWStems(on: root)
        addDSWLeaves(on: root)
        addDSWBees(on: root)
        addDSWDew(on: root)
        addDSWGrass(on: root)
        addDSWButterfly(on: root)
        addDSWStone(on: root)
        addDSWSoil(on: root)
        addDSWCloth(on: root)
        addDSWBase(on: root)
        addDSWShadow(on: root)
        polishSoftObservationDeckMossCrestMaterials(on: root)
    }

    private static func addDSWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softObservationDeckMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSWStems(on root: SCNNode) {
        if root.childNode(withName: "htDSWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softObservationDeckMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softObservationDeckMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSWBees(on root: SCNNode) {
        if root.childNode(withName: "htDSWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softObservationDeckMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSWDew(on root: SCNNode) {
        if root.childNode(withName: "htDSWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softObservationDeckMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softObservationDeckMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softObservationDeckMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSWStone(on root: SCNNode) {
        if root.childNode(withName: "htDSWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softObservationDeckMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObservationDeckMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObservationDeckMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSWBase(on root: SCNNode) {
        if root.childNode(withName: "htDSWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObservationDeckMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObservationDeckMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftObservationDeckMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
