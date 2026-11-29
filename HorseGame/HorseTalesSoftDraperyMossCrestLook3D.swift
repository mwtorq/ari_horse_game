import SceneKit
import UIKit

/// Soft HT SoftDraperyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDraperyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEgyBlooms(on: root)
        addEgyStems(on: root)
        addEgyLeaves(on: root)
        addEgyBees(on: root)
        addEgyDew(on: root)
        addEgyGrass(on: root)
        addEgyButterfly(on: root)
        addEgyStone(on: root)
        addEgySoil(on: root)
        addEgyCloth(on: root)
        addEgyBase(on: root)
        addEgyShadow(on: root)
        polishSoftDraperyMossCrestMaterials(on: root)
    }

    private static func addEgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgyBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDraperyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEgyStems(on root: SCNNode) {
        if root.childNode(withName: "htEgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgyStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDraperyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgyLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDraperyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEgyBees(on root: SCNNode) {
        if root.childNode(withName: "htEgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgyBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDraperyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEgyDew(on root: SCNNode) {
        if root.childNode(withName: "htEgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgyDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDraperyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htEgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgyGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDraperyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgyButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDraperyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEgyStone(on root: SCNNode) {
        if root.childNode(withName: "htEgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgyStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDraperyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEgySoil(on root: SCNNode) {
        if root.childNode(withName: "htEgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgySoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDraperyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htEgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgyCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDraperyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEgyBase(on root: SCNNode) {
        if root.childNode(withName: "htEgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgyBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDraperyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htEgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgyShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDraperyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDraperyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
