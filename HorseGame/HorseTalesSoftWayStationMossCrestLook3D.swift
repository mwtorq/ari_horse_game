import SceneKit
import UIKit

/// Soft HT SoftWayStationMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWayStationMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNfqBlooms(on: root)
        addNfqStems(on: root)
        addNfqLeaves(on: root)
        addNfqBees(on: root)
        addNfqDew(on: root)
        addNfqGrass(on: root)
        addNfqButterfly(on: root)
        addNfqStone(on: root)
        addNfqSoil(on: root)
        addNfqCloth(on: root)
        addNfqBase(on: root)
        addNfqShadow(on: root)
        polishSoftWayStationMossCrestMaterials(on: root)
    }

    private static func addNfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWayStationMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNfqStems(on root: SCNNode) {
        if root.childNode(withName: "htNfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWayStationMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWayStationMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNfqBees(on root: SCNNode) {
        if root.childNode(withName: "htNfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWayStationMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNfqDew(on root: SCNNode) {
        if root.childNode(withName: "htNfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWayStationMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htNfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWayStationMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWayStationMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNfqStone(on root: SCNNode) {
        if root.childNode(withName: "htNfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWayStationMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htNfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWayStationMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htNfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWayStationMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNfqBase(on root: SCNNode) {
        if root.childNode(withName: "htNfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWayStationMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htNfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNfqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWayStationMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWayStationMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
