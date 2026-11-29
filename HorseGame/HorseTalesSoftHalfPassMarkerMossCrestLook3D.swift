import SceneKit
import UIKit

/// Soft HT SoftHalfPassMarkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalfPassMarkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOWBlooms(on: root)
        addFOWStems(on: root)
        addFOWLeaves(on: root)
        addFOWBees(on: root)
        addFOWDew(on: root)
        addFOWGrass(on: root)
        addFOWButterfly(on: root)
        addFOWStone(on: root)
        addFOWSoil(on: root)
        addFOWCloth(on: root)
        addFOWBase(on: root)
        addFOWShadow(on: root)
        polishSoftHalfPassMarkerMossCrestMaterials(on: root)
    }

    private static func addFOWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalfPassMarkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOWStems(on root: SCNNode) {
        if root.childNode(withName: "htFOWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalfPassMarkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalfPassMarkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOWBees(on root: SCNNode) {
        if root.childNode(withName: "htFOWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalfPassMarkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOWDew(on root: SCNNode) {
        if root.childNode(withName: "htFOWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalfPassMarkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalfPassMarkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalfPassMarkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOWStone(on root: SCNNode) {
        if root.childNode(withName: "htFOWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalfPassMarkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalfPassMarkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalfPassMarkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOWBase(on root: SCNNode) {
        if root.childNode(withName: "htFOWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalfPassMarkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalfPassMarkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalfPassMarkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
