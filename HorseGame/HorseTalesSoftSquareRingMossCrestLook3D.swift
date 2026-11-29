import SceneKit
import UIKit

/// Soft HT SoftSquareRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquareRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOWBlooms(on: root)
        addCOWStems(on: root)
        addCOWLeaves(on: root)
        addCOWBees(on: root)
        addCOWDew(on: root)
        addCOWGrass(on: root)
        addCOWButterfly(on: root)
        addCOWStone(on: root)
        addCOWSoil(on: root)
        addCOWCloth(on: root)
        addCOWBase(on: root)
        addCOWShadow(on: root)
        polishSoftSquareRingMossCrestMaterials(on: root)
    }

    private static func addCOWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquareRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOWStems(on root: SCNNode) {
        if root.childNode(withName: "htCOWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquareRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquareRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOWBees(on root: SCNNode) {
        if root.childNode(withName: "htCOWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquareRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOWDew(on root: SCNNode) {
        if root.childNode(withName: "htCOWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquareRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquareRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquareRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOWStone(on root: SCNNode) {
        if root.childNode(withName: "htCOWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquareRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSquareRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSquareRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOWBase(on root: SCNNode) {
        if root.childNode(withName: "htCOWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSquareRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSquareRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquareRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
