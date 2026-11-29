import SceneKit
import UIKit

/// Soft HT SoftBurdockSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBurdockSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addBsdBlooms(on: root)
        addBsdStems(on: root)
        addBsdLeaves(on: root)
        addBsdBees(on: root)
        addBsdDew(on: root)
        addBsdGrass(on: root)
        addBsdButterfly(on: root)
        addBsdStone(on: root)
        addBsdSoil(on: root)
        addBsdCloth(on: root)
        addBsdBase(on: root)
        addBsdShadow(on: root)
        polishSoftBurdockSeedMaterials(on: root)
    }

    private static func addBsdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBsdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBurdockSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsdStems(on root: SCNNode) {
        if root.childNode(withName: "htBsdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBurdockSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBsdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBurdockSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBsdBees(on root: SCNNode) {
        if root.childNode(withName: "htBsdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBurdockSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsdDew(on root: SCNNode) {
        if root.childNode(withName: "htBsdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBurdockSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBsdGrass(on root: SCNNode) {
        if root.childNode(withName: "htBsdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBurdockSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBsdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBsdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBurdockSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsdStone(on root: SCNNode) {
        if root.childNode(withName: "htBsdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBurdockSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsdSoil(on root: SCNNode) {
        if root.childNode(withName: "htBsdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurdockSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsdCloth(on root: SCNNode) {
        if root.childNode(withName: "htBsdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurdockSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsdBase(on root: SCNNode) {
        if root.childNode(withName: "htBsdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurdockSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsdShadow(on root: SCNNode) {
        if root.childNode(withName: "htBsdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurdockSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBurdockSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
