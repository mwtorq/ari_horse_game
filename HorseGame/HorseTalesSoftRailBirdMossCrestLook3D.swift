import SceneKit
import UIKit

/// Soft HT SoftRailBirdMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRailBirdMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMbuBlooms(on: root)
        addMbuStems(on: root)
        addMbuLeaves(on: root)
        addMbuBees(on: root)
        addMbuDew(on: root)
        addMbuGrass(on: root)
        addMbuButterfly(on: root)
        addMbuStone(on: root)
        addMbuSoil(on: root)
        addMbuCloth(on: root)
        addMbuBase(on: root)
        addMbuShadow(on: root)
        polishSoftRailBirdMossCrestMaterials(on: root)
    }

    private static func addMbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRailBirdMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbuStems(on root: SCNNode) {
        if root.childNode(withName: "htMbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRailBirdMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRailBirdMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMbuBees(on root: SCNNode) {
        if root.childNode(withName: "htMbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRailBirdMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbuDew(on root: SCNNode) {
        if root.childNode(withName: "htMbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRailBirdMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htMbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRailBirdMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRailBirdMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbuStone(on root: SCNNode) {
        if root.childNode(withName: "htMbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRailBirdMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htMbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRailBirdMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htMbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRailBirdMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbuBase(on root: SCNNode) {
        if root.childNode(withName: "htMbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRailBirdMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htMbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRailBirdMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRailBirdMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
