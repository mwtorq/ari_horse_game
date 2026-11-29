import SceneKit
import UIKit

/// Soft HT SoftCoastalWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoastalWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCowBlooms(on: root)
        addCowStems(on: root)
        addCowLeaves(on: root)
        addCowBees(on: root)
        addCowDew(on: root)
        addCowGrass(on: root)
        addCowButterfly(on: root)
        addCowStone(on: root)
        addCowSoil(on: root)
        addCowCloth(on: root)
        addCowBase(on: root)
        addCowShadow(on: root)
        polishSoftCoastalWheatCrestMaterials(on: root)
    }

    private static func addCowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoastalWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCowStems(on root: SCNNode) {
        if root.childNode(withName: "htCowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoastalWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoastalWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCowBees(on root: SCNNode) {
        if root.childNode(withName: "htCowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoastalWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCowDew(on root: SCNNode) {
        if root.childNode(withName: "htCowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoastalWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCowGrass(on root: SCNNode) {
        if root.childNode(withName: "htCowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoastalWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoastalWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCowStone(on root: SCNNode) {
        if root.childNode(withName: "htCowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoastalWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCowSoil(on root: SCNNode) {
        if root.childNode(withName: "htCowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoastalWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCowCloth(on root: SCNNode) {
        if root.childNode(withName: "htCowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoastalWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCowBase(on root: SCNNode) {
        if root.childNode(withName: "htCowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoastalWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCowShadow(on root: SCNNode) {
        if root.childNode(withName: "htCowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCowShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoastalWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoastalWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
