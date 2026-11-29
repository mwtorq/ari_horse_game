import SceneKit
import UIKit

/// Soft HT SoftBurdock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBurdockLook3D {

    static func applyAll(on root: SCNNode) {
        addBrdBlooms(on: root)
        addBrdStems(on: root)
        addBrdLeaves(on: root)
        addBrdBees(on: root)
        addBrdDew(on: root)
        addBrdGrass(on: root)
        addBrdButterfly(on: root)
        addBrdStone(on: root)
        addBrdSoil(on: root)
        addBrdCloth(on: root)
        addBrdBase(on: root)
        addBrdShadow(on: root)
        polishSoftBurdockMaterials(on: root)
    }

    private static func addBrdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBrdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBurdockBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrdStems(on root: SCNNode) {
        if root.childNode(withName: "htBrdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBurdockStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBrdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBurdockLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBrdBees(on root: SCNNode) {
        if root.childNode(withName: "htBrdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBurdockBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrdDew(on root: SCNNode) {
        if root.childNode(withName: "htBrdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBurdockDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBrdGrass(on root: SCNNode) {
        if root.childNode(withName: "htBrdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBurdockGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBrdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBrdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBurdockButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrdStone(on root: SCNNode) {
        if root.childNode(withName: "htBrdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBurdockStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrdSoil(on root: SCNNode) {
        if root.childNode(withName: "htBrdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurdockSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrdCloth(on root: SCNNode) {
        if root.childNode(withName: "htBrdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurdockCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrdBase(on root: SCNNode) {
        if root.childNode(withName: "htBrdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurdockBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrdShadow(on root: SCNNode) {
        if root.childNode(withName: "htBrdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurdockShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBurdockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
