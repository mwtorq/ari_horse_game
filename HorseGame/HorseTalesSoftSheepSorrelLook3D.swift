import SceneKit
import UIKit

/// Soft HT SoftSheepSorrel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSheepSorrelLook3D {

    static func applyAll(on root: SCNNode) {
        addSwsBlooms(on: root)
        addSwsStems(on: root)
        addSwsLeaves(on: root)
        addSwsBees(on: root)
        addSwsDew(on: root)
        addSwsGrass(on: root)
        addSwsButterfly(on: root)
        addSwsStone(on: root)
        addSwsSoil(on: root)
        addSwsCloth(on: root)
        addSwsBase(on: root)
        addSwsShadow(on: root)
        polishSoftSheepSorrelMaterials(on: root)
    }

    private static func addSwsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSheepSorrelBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwsStems(on root: SCNNode) {
        if root.childNode(withName: "htSwsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSheepSorrelStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSheepSorrelLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwsBees(on root: SCNNode) {
        if root.childNode(withName: "htSwsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSheepSorrelBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwsDew(on root: SCNNode) {
        if root.childNode(withName: "htSwsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSheepSorrelDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwsGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSheepSorrelGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSheepSorrelButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwsStone(on root: SCNNode) {
        if root.childNode(withName: "htSwsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSheepSorrelStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwsSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSheepSorrelSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwsCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSheepSorrelCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwsBase(on root: SCNNode) {
        if root.childNode(withName: "htSwsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSheepSorrelBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwsShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSheepSorrelShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSheepSorrelMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
