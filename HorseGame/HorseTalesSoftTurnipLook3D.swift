import SceneKit
import UIKit

/// Soft HT SoftTurnip accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurnipLook3D {

    static func applyAll(on root: SCNNode) {
        addTrnBlooms(on: root)
        addTrnStems(on: root)
        addTrnLeaves(on: root)
        addTrnBees(on: root)
        addTrnDew(on: root)
        addTrnGrass(on: root)
        addTrnButterfly(on: root)
        addTrnStone(on: root)
        addTrnSoil(on: root)
        addTrnCloth(on: root)
        addTrnBase(on: root)
        addTrnShadow(on: root)
        polishSoftTurnipMaterials(on: root)
    }

    private static func addTrnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurnipBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrnStems(on root: SCNNode) {
        if root.childNode(withName: "htTrnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurnipStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurnipLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrnBees(on root: SCNNode) {
        if root.childNode(withName: "htTrnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurnipBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrnDew(on root: SCNNode) {
        if root.childNode(withName: "htTrnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurnipDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrnGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurnipGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurnipButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrnStone(on root: SCNNode) {
        if root.childNode(withName: "htTrnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurnipStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrnSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurnipSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrnCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurnipCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrnBase(on root: SCNNode) {
        if root.childNode(withName: "htTrnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurnipBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrnShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurnipShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurnipMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
