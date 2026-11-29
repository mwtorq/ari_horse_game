import SceneKit
import UIKit

/// Soft HT SoftDoorStopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoorStopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZRBlooms(on: root)
        addDZRStems(on: root)
        addDZRLeaves(on: root)
        addDZRBees(on: root)
        addDZRDew(on: root)
        addDZRGrass(on: root)
        addDZRButterfly(on: root)
        addDZRStone(on: root)
        addDZRSoil(on: root)
        addDZRCloth(on: root)
        addDZRBase(on: root)
        addDZRShadow(on: root)
        polishSoftDoorStopMossCrestMaterials(on: root)
    }

    private static func addDZRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoorStopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZRStems(on root: SCNNode) {
        if root.childNode(withName: "htDZRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoorStopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoorStopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZRBees(on root: SCNNode) {
        if root.childNode(withName: "htDZRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoorStopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZRDew(on root: SCNNode) {
        if root.childNode(withName: "htDZRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoorStopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoorStopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoorStopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZRStone(on root: SCNNode) {
        if root.childNode(withName: "htDZRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoorStopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDoorStopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDoorStopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZRBase(on root: SCNNode) {
        if root.childNode(withName: "htDZRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDoorStopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDoorStopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoorStopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
