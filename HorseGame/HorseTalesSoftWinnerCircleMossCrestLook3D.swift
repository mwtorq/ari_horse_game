import SceneKit
import UIKit

/// Soft HT SoftWinnerCircleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinnerCircleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJABlooms(on: root)
        addGJAStems(on: root)
        addGJALeaves(on: root)
        addGJABees(on: root)
        addGJADew(on: root)
        addGJAGrass(on: root)
        addGJAButterfly(on: root)
        addGJAStone(on: root)
        addGJASoil(on: root)
        addGJACloth(on: root)
        addGJABase(on: root)
        addGJAShadow(on: root)
        polishSoftWinnerCircleMossCrestMaterials(on: root)
    }

    private static func addGJABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinnerCircleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJAStems(on root: SCNNode) {
        if root.childNode(withName: "htGJAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinnerCircleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinnerCircleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJABees(on root: SCNNode) {
        if root.childNode(withName: "htGJABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinnerCircleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJADew(on root: SCNNode) {
        if root.childNode(withName: "htGJADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinnerCircleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinnerCircleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinnerCircleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJAStone(on root: SCNNode) {
        if root.childNode(withName: "htGJAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinnerCircleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJASoil(on root: SCNNode) {
        if root.childNode(withName: "htGJASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWinnerCircleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJACloth(on root: SCNNode) {
        if root.childNode(withName: "htGJACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWinnerCircleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJABase(on root: SCNNode) {
        if root.childNode(withName: "htGJABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWinnerCircleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWinnerCircleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinnerCircleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
